{
	programs.rmpc.themes.main =
	''
    #![enable(implicit_some)]
    #![enable(unwrap_newtypes)]
    #![enable(unwrap_variant_newtypes)]
    (
        default_album_art_path: None,

        background_color: None,
        text_color: None,
        header_background_color: None,
        modal_background_color: None,
        modal_backdrop: false,

        level_styles: (
            info: (fg: "blue", bg: "black"),
            warn: (fg: "yellow", bg: "black"),
            error: (fg: "red", bg: "black"),
            debug: (fg: "light_green", bg: "black"),
            trace: (fg: "magenta", bg: "black"),
        ),

        symbols: (
            song: "󰎇 ",
            playlist: "󰲸 ",
            marker: "󰓾 ",
            dir: "🖿 ",
            ellipsis: "…",
            song_style: None,
            dir_style: None,
            playlist_style: None,
        ),

        scrollbar: (
            symbols: ["│", "█", "▲", "▼"],
            track_style: (),
            ends_style: (),
            thumb_style: (fg: "blue"),
        ),

        progress_bar: (
            symbols: [
                "◖█",
                "█",
                "█",
                "█",
                "█◗",
            ],
            elapsed_style: (fg: "white"),
            thumb_style: (fg: "white"),
            track_style: (fg: "black"),
            use_track_when_empty: false,
        ),

        components: {
            "currently-playing:data": Pane(Property(
                content: [
                    (kind: Property(Song(Title))),
                ],
                scroll_speed: 2,
                align: Left,
            )),
            "currently-playing:meta": Pane(Property(
                content: [
                    (kind: Property(Song(Artist))),
                ],
                scroll_speed: 2,
                align: Left,
            )),
            "currently-playing:title": Split(
                direction: Vertical,
                panes: [
                    (
                        size: "1",
                        pane: Pane(Empty()),
                    ),
                    (
                        size: "1",
                        pane: Component("currently-playing:data"),
                    ),
                    (
                        size: "1",
                        pane: Component("currently-playing:meta"),
                    ),
                ],
            ),
            "currently-playing": Split(
                direction: Horizontal,
                panes: [
                    (
                        size: "30%",
                        pane: Pane(AlbumArt),
                    ),
                    (
                        size: "1",
                        pane: Pane(Empty()),
                    ),
                    (
                        size: "70%",
                        pane: Component("currently-playing:title"),
                    )
                ],
            ),

            "song-progress:status": Pane(Property(
                content: [
                    (kind: Property(Status(Elapsed))),
                    (kind: Text(">    ")),
                    (kind: Transform(Replace(
                        content: (kind: Property(Status(StateV2()))),
                        replacements: [
                            (
                                match: "Stopped",
                                replace: (kind: Text("")),
                            ),
                            (
                                match: "Playing",
                                replace: (kind: Text("")),
                            ),
                            (
                                match: "Paused",
                                replace: (kind: Text("")),
                            ),
                        ],
                    ))),
                    (kind: Text("    <")),
                    (kind: Property(Status(Duration))),
                ],
                align: Center,
            )),
            "song-progress:modes": Pane(Property(
                content: [
                    (kind: Transform(Replace(
                        content: (kind: Property(Status(ConsumeV2()))),
                        replacements: [
                            (
                                match: "On",
                                replace: (
                                    kind: Text("  "),
                                    style: (fg: "green"),
                                ),
                            ),
                            (
                                match: "OS",
                                replace: (
                                    kind: Text("  "),
                                    style: (fg: "red"),
                                ),
                            ),
                            (
                                match: "Off",
                                replace: (
                                    kind: Text("  "),
                                    style: (fg: "gray"),
                                ),
                            ),
                        ],
                    ))),

                    (kind: Transform(Replace(
                        content: (kind: Property(Status(RepeatV2()))),
                        replacements: [
                            (
                                match: "On",
                                replace: (
                                    kind: Text("  "),
                                    style: (fg: "green"),
                                ),
                            ),
                            (
                                match: "Off",
                                replace: (
                                    kind: Text("  "),
                                    style: (fg: "gray"),
                                ),
                            ),
                        ],
                    ))),

                    (kind: Transform(Replace(
                        content: (kind: Property(Status(RandomV2()))),
                        replacements: [
                            (
                                match: "On",
                                replace: (
                                    kind: Text("  "),
                                    style: (fg: "green"),
                                ),
                            ),
                            (
                                match: "Off",
                                replace: (
                                    kind: Text("  "),
                                    style: (fg: "gray"),
                                ),
                            ),
                        ],
                    ))),

                    (kind: Transform(Replace(
                        content: (kind: Property(Status(SingleV2()))),
                        replacements: [
                            (
                                match: "On",
                                replace: (
                                    kind: Text(" 󰑘 "),
                                    style: (fg: "green"),
                                ),
                            ),
                            (
                                match: "OS",
                                replace: (
                                    kind: Text(" 󰑘 "),
                                    style: (fg: "red"),
                                ),
                            ),
                            (
                                match: "Off",
                                replace: (
                                    kind: Text(" 󰑘 "),
                                    style: (fg: "gray"),
                                ),
                            ),
                        ],
                    ))),
                ],
                align: Center,
            )),
            "song-progress": Split(
                direction: Vertical,
                panes: [
                    (
                        size: "1",
                        pane: Pane(Empty()),
                    ),
                    (
                        size: "1",
                        pane: Component("song-progress:status"),
                    ),
                    (
                        size: "1",
                        pane: Pane(ProgressBar),
                    ),
                    (
                        size: "1",
                        pane: Component("song-progress:modes"),
                    ),
                ],
            ),

            "misc-status:input": Pane(Property(
                content: [
                    (kind: Property(Status(InputBuffer()))),
                    (kind: Text(" ")),
                    (kind: Transform(Replace(
                        content: (kind: Property(Status(InputMode()))),
                        replacements: [
                            (
                                match: "Normal",
                                replace: (kind: Text("n")),
                            ),
                            (
                                match: "Insert",
                                replace: (kind: Text("i")),
                            ),
                        ],
                    ))),
                    (kind: Text(" ")),
                ],
                align: Right,
            )),
            "misc-status:volume": Split(
                direction: Horizontal,
                panes: [
                    (
                        size: "100%",
                        pane: Pane(Volume(kind: Slider(
                            symbols: (
                                start: None,
                                filled: "─",
                                thumb: "●",
                                track: "─",
                                end: None,
                            ),
                        ))),
                    ),
                    (
                        size: "4",
                        pane: Pane(Property(
                            content: [
                                (kind: Text(" ")),
                                (kind: Property(Status(Volume))),
                            ],
                            align: Right,
                        )),
                    ),
                ],
            ),
            "misc-status": Split(
                direction: Vertical,
                panes: [
                    (
                        size: "1",
                        pane: Pane(Empty()),
                    ),
                    (
                        size: "1",
                        pane: Component("misc-status:volume"),
                    ),
                    (
                        size: "1",
                        pane: Component("misc-status:input"),
                    ),
                ],
            ),

            "status-bar": Split(
                direction: Vertical,
                panes: [
                    (
                        size: "1",
                        pane: Pane(Tabs),
                    ),
                    (
                        size: "4",
                        pane: Split(
                            direction: Horizontal,
                            panes: [
                                (
                                    size: "1",
                                    pane: Pane(Empty()),
                                ),
                                (
                                    size: "30%",
                                    pane: Split(
                                        direction: Horizontal,
                                        panes: [
                                            (
                                                size: "100%",
                                                pane: Component("currently-playing"),
                                            ),
                                            (
                                                size: "2",
                                                pane: Pane(Empty()),
                                            ),
                                        ],
                                    ),
                                ),
                                (
                                    size: "1",
                                    pane: Pane(Empty()),
                                ),
                                (
                                    size: "40%",
                                    pane: Component("song-progress"),
                                ),
                                (
                                    size: "1",
                                    pane: Pane(Empty()),
                                ),
                                (
                                    size: "30%",
                                    pane: Split(
                                        direction: Horizontal,
                                        panes: [
                                            (
                                                size: "2",
                                                pane: Pane(Empty()),
                                            ),
                                            (
                                                size: "100%",
                                                pane: Component("misc-status"),
                                            ),
                                            (
                                                size: "1",
                                                pane: Pane(Empty()),
                                            ),
                                        ],
                                    ),
                                ),
                            ],
                        ),
                    ),
                ],
            ),

            "tab:playing": Split(
                direction: Vertical,
                panes: [
                    (
                        size: "100%",
                        pane: Pane(AlbumArt),
                    ),
                    (
                        size: "5",
                        pane: Component("status-bar"),
                        borders: "NONE",
                    ),
                ],
            ),
            "tab:queue": Split(
                direction: Vertical,
                panes: [
                    (
                        size: "100%",
                        pane: Split(
                            direction: Vertical,
                            panes: [
                                (
                                    size: "10%",
                                    pane: Pane(QueueHeader()),
                                ),
                                (
                                    size: "90%",
                                    pane: Pane(Queue),
                                ),
                            ],
                        ),
                        borders: "ALL",
                        border_symbols: Rounded,
                    ),
                    (
                        size: "5",
                        pane: Component("status-bar"),
                        borders: "NONE",
                    ),
                ],
            ),
            "tab:search": Split(
                direction: Vertical,
                panes: [
                    (
                        size: "100%",
                        pane: Pane(Search),
                        borders: "ALL",
                        border_symbols: Rounded,
                    ),
                    (
                        size: "5",
                        pane: Component("status-bar"),
                        borders: "NONE",
                    ),
                ],
            ),
            "tab:playlists": Split(
                direction: Vertical,
                panes: [
                    (
                        size: "100%",
                        pane: Pane(Playlists),
                        borders: "ALL",
                        border_symbols: Rounded,
                    ),
                    (
                        size: "5",
                        pane: Component("status-bar"),
                        borders: "NONE",
                    ),
                ],
            ),
            "tab:albums": Split(
                direction: Vertical,
                panes: [
                    (
                        size: "100%",
                        pane: Pane(Albums),
                        borders: "ALL",
                        border_symbols: Rounded,
                    ),
                    (
                        size: "5",
                        pane: Component("status-bar"),
                        borders: "NONE",
                    ),
                ],
            ),
            "tab:dirs": Split(
                direction: Vertical,
                panes: [
                    (
                        size: "100%",
                        pane: Pane(Directories),
                        borders: "ALL",
                        border_symbols: Rounded,
                    ),
                    (
                        size: "5",
                        pane: Component("status-bar"),
                        borders: "NONE",
                    ),
                ],
            ),
        },
        layout: Pane(TabContent),
    )
	'';
}
