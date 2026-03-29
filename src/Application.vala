/**
 * SPDX-License-Identifier: GPL-3.0-or-later
 *
 * @file Application.vala
 * @brief Main GTK application entry point
 */

using Gtk;

public class Tuner.Application : Gtk.Application {
    private MainWindow main_window;

    public Application() {
        Object(
            application_id: "io.github.tuner_labs.tuner",
            flags: ApplicationFlags.FLAGS_NONE
        );
    }

    protected override void activate() {
        if (main_window == null) {
            main_window = new MainWindow(this);
            main_window.show_all();
        }
        main_window.present();
    }

    public static int main(string[] args) {
        var app = new Application();
        return app.run(args);
    }
}