/**
 * SPDX-License-Identifier: GPL-3.0-or-later
 *
 * @file StationController.vala
 * @brief Controller bridging tuner-core FFI with UI
 */

using GLib;

/**
 * @class StationController
 * @brief Manages station data and search via tuner-core
 */
public class Tuner.Controllers.StationController : GLib.Object {

    public signal void stations_loaded(GLib.List<Station> stations);
    public signal void search_error(string message);

    private TunerCore.DataProvider provider;
    private TunerCore.SearchParams search_params;

    construct {
        try {
            provider = new TunerCore.RadioBrowserProvider();
            provider.initialize.begin((obj, res) => {
                try {
                    provider.initialize.end(res);
                    debug("Station controller initialized");
                } catch (Error e) {
                    warning("Failed to initialize provider: %s", e.message);
                    search_error(e.message);
                }
            });
        } catch (Error e) {
            warning("Error creating provider: %s", e.message);
        }
    }

    public void search_async(string text, string country, string[]? tags) {
        search_params = new TunerCore.SearchParams();
        
        if (text != "") {
            search_params.set_text(text);
        }
        if (country != "") {
            search_params.set_country_code(country);
        }
        if (tags != null) {
            foreach (var tag in tags) {
                search_params.add_tag(tag);
            }
        }

        provider.search_async(search_params, 50, 0, (obj, res) => {
            try {
                var stations = provider.search_async.end(res);
                stations_loaded(stations);
            } catch (Error e) {
                warning("Search error: %s", e.message);
                search_error(e.message);
            }
        });
    }

    public void report_click(string station_uuid) {
        provider.report_click_async(station_uuid, (obj, res) => {
            try {
                provider.report_click_async.end(res);
                debug("Reported click for: %s", station_uuid);
            } catch (Error e) {
                warning("Failed to report click: %s", e.message);
            }
        });
    }

    public void vote(string station_uuid) {
        provider.vote_async(station_uuid, (obj, res) => {
            try {
                provider.vote_async.end(res);
                debug("Voted for: %s", station_uuid);
            } catch (Error e) {
                warning("Failed to vote: %s", e.message);
            }
        });
    }
}