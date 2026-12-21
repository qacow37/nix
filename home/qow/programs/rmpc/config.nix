{
	programs.rmpc.config = ''
    (
        theme: Some("main"),
        enable_mouse: false,
        ignore_leading_the: false,

        search: (
            case_sensitive: false,
            search_button: false,
            custom_query: true,
            mode: Regex,
            tags: [
                (label: "Title", value: "title"),
                (label: "Genre", value: "genre"),
                (label: "Artist", value: "artist"),
                (label: "Album", value: "album"),
            ],
        ),

        keybinds: (
            clear: true,
            global: {
                "q": Quit,
                "?": ShowHelp,
                ":": CommandMode,

                "mr": ToggleRepeat,
                "mx": ToggleRandom,
                "mc": ToggleConsume,
                "ms": ToggleSingle,
                "p": TogglePause,
                "s": Stop,

                "<": PreviousTrack,
                ">": NextTrack,
                ",": SeekBack,
                ".": SeekForward,

                "<Tab>": NextTab,
                "<S-Tab>": PreviousTab,
            },
            navigation: {
                "<Esc>": Close,
                "<Enter>": Confirm,

                "h": Left,
                "j": Down,
                "k": Up,
                "l": Right,
                "<C-u>": UpHalf,
                "<C-d>": DownHalf,
                "K": MoveUp,
                "J": MoveDown,
                "gg": Top,
                "G": Bottom,

                "<Space>": Select,
                "<C-Space>": InvertSelection,

                "/": EnterSearch,
                "n": NextResult,
                "N": PreviousResult,

                "a": AddOptions(kind: Action(AddOpts(
                    all: false,
                    autoplay: None,
                    position: EndOfQueue,
                ))),
                "i": AddOptions(kind: Action(AddOpts(
                    all: false,
                    autoplay: None,
                    position: AfterCurrentSong,
                ))),
                "D": Delete,

                "<C-p>r": Rename,
                "<C-p>ss": Save(kind: Modal(
                    all: false,
                    current: false,
                    duplicates_strategy: Ask,
                )),
                "<C-p>sa": Save(kind: Modal(
                    all: true,
                    current: false,
                    duplicates_strategy: Ask,
                )),
            },
            queue: {
                "d": Delete,
                "D": DeleteAll,

                "<Enter>": Play,
                "gc": JumpToCurrent,

                "X": Shuffle,
            },
        ),

        tabs: ([
            (
                name: "playing",
                pane: Component("tab:playing"),
            ),
            (
                name: "queue",
                pane: Component("tab:queue"),
            ),
            (
                name: "search",
                pane: Component("tab:search"),
            ),
            (
                name: "playlists",
                pane: Component("tab:playlists"),
            ),
            (
                name: "albums",
                pane: Component("tab:albums"),
            ),
            (
                name: "dirs",
                pane: Component("tab:dirs"),
            ),
        ]),
    )
	'';
}
