/**
 * SPDX-License-Identifier: GPL-3.0-or-later
 *
 * @file MainWindow.vala
 * @brief Main application window
 */

using Gtk;

[GtkTemplate (ui = "/io/github/tuner_labs/tuner/ui/main-window.ui")]
public class Tuner.Views.MainWindow : Gtk.ApplicationWindow {
    [GtkChild]
    unowned Gtk.Box main_box;

    [GtkChild]
    unowned Gtk.SearchEntry search_entry;

    [GtkChild]
    unowned Gtk.ListBox stations_list;

    private Models.AppState app_state;
    private Widgets.PlayerView player_view;

    public MainWindow(Gtk.Application app) {
        Object(application: app);
        init_ui();
    }

    [GtkCallback]
    private void on_search_changed(Gtk.Editable editable) {
        var text = search_entry.get_text();
        app_state.station_controller.search_async(text, "", null);
    }

    private void init_ui() {
        app_state = Models.AppState.get_instance();
        
        set_title("Tuner");
        set_default_size(800, 600);

        // Connect signals
        app_state.station_controller.stations_loaded.connect(on_stations_loaded);

        // Create player view
        player_view = new Widgets.PlayerView();
        main_box.pack_start(player_view, false, false, 0);
        main_box.reorder_child(player_view, 0);
        main_box.show_all();
    }

    private void on_stations_loaded(GLib.List<TunerCore.Station> stations) {
        stations_list.foreach((widget) => stations_list.remove(widget));

        foreach (var station in stations) {
            var row = new Widgets.StationRow(station);
            stations_list.add(row);
        }
        stations_list.show_all();
    }
}