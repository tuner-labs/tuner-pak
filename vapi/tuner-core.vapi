/**
 * SPDX-License-Identifier: GPL-3.0-or-later
 *
 * @file tuner-core.vapi
 * @brief Vala bindings for tuner-core Rust library
 */

[CCode (cprefix = "TunerCore", lower_case_cprefix = "tuner_core_")]
namespace TunerCore {

    /**
     * A radio station
     */
    [CCode (type_id = "")]
    public struct Station {
        public string station_uuid;
        public string name;
        public string url;
        public string url_resolved;
        public string country;
        public string language;
        public string codec;
        public int32 bitrate;
        public int32 votes;
        public int32 click_count;
        public bool starred;
    }

    /**
     * A radio station tag/category
     */
    [CCode (type_id = "")]
    public struct Tag {
        public string name;
        public int32 station_count;
    }

    /**
     * Search parameters
     */
    [CCode (type_id = "")]
    public class SearchParams {
        public SearchParams();
        public void set_text(string text);
        public void set_country_code(string code);
        public void add_tag(string tag);
        public void set_reversed(bool reversed);
    }

    /**
     * Data provider interface
     */
    public abstract class DataProvider : GLib.Object {
        public abstract async void initialize() throws GLib.Error;
        public abstract async GLib.List<Station> search(SearchParams params, ulong limit, ulong offset) throws GLib.Error;
        public abstract async Station get_station(string uuid) throws GLib.Error;
        public abstract async GLib.List<Tag> get_tags(ulong offset, ulong limit) throws GLib.Error;
        public abstract async void report_click(string station_uuid) throws GLib.Error;
        public abstract async void vote(string station_uuid) throws GLib.Error;
        public abstract string get_name();
    }

    /**
     * Radio Browser provider implementation
     */
    [CCode (type_id = "")]
    public class RadioBrowserProvider : DataProvider {
        public RadioBrowserProvider();
    }
}