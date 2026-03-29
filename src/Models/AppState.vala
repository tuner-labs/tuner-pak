/**
 * SPDX-License-Identifier: GPL-3.0-or-later
 *
 * @file AppState.vala
 * @brief Centralized application state
 */

using TunerCore;

/**
 * @class AppState
 * @brief Manages the global application state
 */
public class Tuner.Models.AppState : GLib.Object {
    
    public signal void current_station_changed(Station? station);
    public signal void playback_state_changed(int state);

    private static AppState instance;
    
    public Controllers.PlayerController player_controller { get; construct; }
    public Controllers.StationController station_controller { get; construct; }
    public Services.Settings settings { get; construct; }

    private Station? _current_station;

    public Station? current_station {
        get { return _current_station; }
        set {
            if (_current_station != value) {
                _current_station = value;
                current_station_changed(_current_station);
                if (player_controller != null && value != null) {
                    player_controller.play_station(value);
                }
            }
        }
    }

    private AppState() {
        player_controller = new Controllers.PlayerController();
        station_controller = new Controllers.StationController();
        settings = new Services.Settings();
    }

    public static unowned AppState get_instance() {
        if (instance == null) {
            instance = new AppState();
        }
        return instance;
    }
}