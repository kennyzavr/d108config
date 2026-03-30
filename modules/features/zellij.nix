{ self, ... }:
{
  flake.wrappers.zellij =
    {
      lib,
      wlib,
      config,
      pkgs,
      ...
    }:
    let
      inherit (config.features.style) colors;
    in
    {
      imports = [
        wlib.modules.default
        self.modules.generic.style
      ];

      options = {
        settings = lib.mkOption {
          type = lib.types.submodule {
            freeformType = lib.types.attrs;
          };
        };
        "config.kdl" = lib.mkOption {
          type = wlib.types.file pkgs;
          default.content = wlib.toKdl config.settings;
        };
      };

      config = {
        settings = {
          # copy_command = "wl-copy";
          # default_layout = "compact";

          keybinds = _: {
            props = [ { clear-defaults = true; } ];
            content = [
              {
                normal = {
                  # bind = [
                  #   { bind = _: { props = [ "Alt c" ]; content = { Copy = _: {}; }; }; }
                  # ];
                };
              }
              {
                locked = [
                  {
                    bind = _: {
                      props = [ "Ctrl a" ];
                      content = {
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                ];
              }
              {
                resize = [
                  {
                    bind = _: {
                      props = [ "Ctrl n" ];
                      content = {
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [
                        "h"
                        "Left"
                      ];
                      content = {
                        Resize = "Increase Left";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [
                        "j"
                        "Down"
                      ];
                      content = {
                        Resize = "Increase Down";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [
                        "k"
                        "Up"
                      ];
                      content = {
                        Resize = "Increase Up";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [
                        "l"
                        "Right"
                      ];
                      content = {
                        Resize = "Increase Right";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "H" ];
                      content = {
                        Resize = "Decrease Left";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "J" ];
                      content = {
                        Resize = "Decrease Down";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "K" ];
                      content = {
                        Resize = "Decrease Up";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "L" ];
                      content = {
                        Resize = "Decrease Right";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [
                        "="
                        "+"
                      ];
                      content = {
                        Resize = "Increase";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "-" ];
                      content = {
                        Resize = "Decrease";
                      };
                    };
                  }
                ];
              }
              {
                pane = [
                  {
                    bind = _: {
                      props = [ "Ctrl p" ];
                      content = {
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [
                        "h"
                        "Left"
                      ];
                      content = {
                        MoveFocus = "Left";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [
                        "l"
                        "Right"
                      ];
                      content = {
                        MoveFocus = "Right";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [
                        "j"
                        "Down"
                      ];
                      content = {
                        MoveFocus = "Down";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [
                        "k"
                        "Up"
                      ];
                      content = {
                        MoveFocus = "Up";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "p" ];
                      content = {
                        SwitchFocus = _: { };
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "n" ];
                      content = {
                        NewPane = _: { };
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "d" ];
                      content = {
                        NewPane = "Down";
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "r" ];
                      content = {
                        NewPane = "Right";
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "s" ];
                      content = {
                        NewPane = "stacked";
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "x" ];
                      content = {
                        CloseFocus = _: { };
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "f" ];
                      content = {
                        ToggleFocusFullscreen = _: { };
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "z" ];
                      content = {
                        TogglePaneFrames = _: { };
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "w" ];
                      content = {
                        ToggleFloatingPanes = _: { };
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "e" ];
                      content = {
                        TogglePaneEmbedOrFloating = _: { };
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "c" ];
                      content = {
                        SwitchToMode = "RenamePane";
                        PaneNameInput = 0;
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "i" ];
                      content = {
                        TogglePanePinned = _: { };
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                ];
              }
              {
                move = [
                  {
                    bind = _: {
                      props = [ "Ctrl h" ];
                      content = {
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [
                        "n"
                        "Tab"
                      ];
                      content = {
                        MovePane = _: { };
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "p" ];
                      content = {
                        MovePaneBackwards = _: { };
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [
                        "h"
                        "Left"
                      ];
                      content = {
                        MovePane = "Left";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [
                        "j"
                        "Down"
                      ];
                      content = {
                        MovePane = "Down";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [
                        "k"
                        "Up"
                      ];
                      content = {
                        MovePane = "Up";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [
                        "l"
                        "Right"
                      ];
                      content = {
                        MovePane = "Right";
                      };
                    };
                  }
                ];
              }
              {
                tab = [
                  {
                    bind = _: {
                      props = [ "Ctrl t" ];
                      content = {
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "r" ];
                      content = {
                        SwitchToMode = "RenameTab";
                        TabNameInput = 0;
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [
                        "h"
                        "Left"
                        "Up"
                        "k"
                      ];
                      content = {
                        GoToPreviousTab = _: { };
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [
                        "l"
                        "Right"
                        "Down"
                        "j"
                      ];
                      content = {
                        GoToNextTab = _: { };
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "n" ];
                      content = {
                        NewTab = _: { };
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "x" ];
                      content = {
                        CloseTab = _: { };
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "s" ];
                      content = {
                        ToggleActiveSyncTab = _: { };
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "b" ];
                      content = {
                        BreakPane = _: { };
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "]" ];
                      content = {
                        BreakPaneRight = _: { };
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "[" ];
                      content = {
                        BreakPaneLeft = _: { };
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "1" ];
                      content = {
                        GoToTab = 1;
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "2" ];
                      content = {
                        GoToTab = 2;
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "3" ];
                      content = {
                        GoToTab = 3;
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "4" ];
                      content = {
                        GoToTab = 4;
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "5" ];
                      content = {
                        GoToTab = 5;
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "6" ];
                      content = {
                        GoToTab = 6;
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "7" ];
                      content = {
                        GoToTab = 7;
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "8" ];
                      content = {
                        GoToTab = 8;
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "9" ];
                      content = {
                        GoToTab = 9;
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "Tab" ];
                      content = {
                        ToggleTab = _: { };
                      };
                    };
                  }
                ];
              }
              {
                scroll = [
                  {
                    bind = _: {
                      props = [ "Ctrl s" ];
                      content = {
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "e" ];
                      content = {
                        EditScrollback = _: { };
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "s" ];
                      content = {
                        SwitchToMode = "EnterSearch";
                        SearchInput = 0;
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "Ctrl c" ];
                      content = {
                        ScrollToBottom = _: { };
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [
                        "j"
                        "Down"
                      ];
                      content = {
                        ScrollDown = _: { };
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [
                        "k"
                        "Up"
                      ];
                      content = {
                        ScrollUp = _: { };
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [
                        "Ctrl f"
                        "PageDown"
                        "Right"
                        "l"
                      ];
                      content = {
                        PageScrollDown = _: { };
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [
                        "Ctrl b"
                        "PageUp"
                        "Left"
                        "h"
                      ];
                      content = {
                        PageScrollUp = _: { };
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "d" ];
                      content = {
                        HalfPageScrollDown = _: { };
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "u" ];
                      content = {
                        HalfPageScrollUp = _: { };
                      };
                    };
                  }
                  # { bind = _: { props = [ "Alt c" ]; content = { Copy = _: {}; }; }; }
                ];
              }
              {
                search = [
                  {
                    bind = _: {
                      props = [ "Ctrl s" ];
                      content = {
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "Ctrl c" ];
                      content = {
                        ScrollToBottom = _: { };
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [
                        "j"
                        "Down"
                      ];
                      content = {
                        ScrollDown = _: { };
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [
                        "k"
                        "Up"
                      ];
                      content = {
                        ScrollUp = _: { };
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [
                        "Ctrl f"
                        "PageDown"
                        "Right"
                        "l"
                      ];
                      content = {
                        PageScrollDown = _: { };
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [
                        "Ctrl b"
                        "PageUp"
                        "Left"
                        "h"
                      ];
                      content = {
                        PageScrollUp = _: { };
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "d" ];
                      content = {
                        HalfPageScrollDown = _: { };
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "u" ];
                      content = {
                        HalfPageScrollUp = _: { };
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "n" ];
                      content = {
                        Search = "down";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "p" ];
                      content = {
                        Search = "up";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "c" ];
                      content = {
                        SearchToggleOption = "CaseSensitivity";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "w" ];
                      content = {
                        SearchToggleOption = "Wrap";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "o" ];
                      content = {
                        SearchToggleOption = "WholeWord";
                      };
                    };
                  }
                ];
              }
              {
                entersearch = [
                  {
                    bind = _: {
                      props = [
                        "Ctrl c"
                        "Esc"
                      ];
                      content = {
                        SwitchToMode = "Scroll";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "Enter" ];
                      content = {
                        SwitchToMode = "Search";
                      };
                    };
                  }
                ];
              }
              {
                renametab = [
                  {
                    bind = _: {
                      props = [ "Ctrl c" ];
                      content = {
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "Esc" ];
                      content = {
                        UndoRenameTab = _: { };
                        SwitchToMode = "Tab";
                      };
                    };
                  }
                ];
              }
              {
                renamepane = [
                  {
                    bind = _: {
                      props = [ "Ctrl c" ];
                      content = {
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "Esc" ];
                      content = {
                        UndoRenamePane = _: { };
                        SwitchToMode = "Pane";
                      };
                    };
                  }
                ];
              }
              {
                session = [
                  {
                    bind = _: {
                      props = [ "Ctrl o" ];
                      content = {
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "Ctrl s" ];
                      content = {
                        SwitchToMode = "Scroll";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "d" ];
                      content = {
                        Detach = _: { };
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "w" ];
                      content = {
                        LaunchOrFocusPlugin = _: {
                          props = [ "session-manager" ];
                          content = {
                            floating = true;
                            move_to_focused_tab = true;
                          };
                        };
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "c" ];
                      content = {
                        LaunchOrFocusPlugin = _: {
                          props = [ "configuration" ];
                          content = {
                            floating = true;
                            move_to_focused_tab = true;
                          };
                        };
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "p" ];
                      content = {
                        LaunchOrFocusPlugin = _: {
                          props = [ "plugin-manager" ];
                          content = {
                            floating = true;
                            move_to_focused_tab = true;
                          };
                        };
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "a" ];
                      content = {
                        LaunchOrFocusPlugin = _: {
                          props = [ "zellij:about" ];
                          content = {
                            floating = true;
                            move_to_focused_tab = true;
                          };
                        };
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "s" ];
                      content = {
                        LaunchOrFocusPlugin = _: {
                          props = [ "zellij:share" ];
                          content = {
                            floating = true;
                            move_to_focused_tab = true;
                          };
                        };
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                ];
              }
              {
                tmux = [
                  {
                    bind = _: {
                      props = [ "[" ];
                      content = {
                        SwitchToMode = "Scroll";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "Ctrl b" ];
                      content = {
                        Write = 2;
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "\"" ];
                      content = {
                        NewPane = "Down";
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "%" ];
                      content = {
                        NewPane = "Right";
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "z" ];
                      content = {
                        ToggleFocusFullscreen = _: { };
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "c" ];
                      content = {
                        NewTab = _: { };
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "," ];
                      content = {
                        SwitchToMode = "RenameTab";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "p" ];
                      content = {
                        GoToPreviousTab = _: { };
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "n" ];
                      content = {
                        GoToNextTab = _: { };
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "Left" ];
                      content = {
                        MoveFocus = "Left";
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "Right" ];
                      content = {
                        MoveFocus = "Right";
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "Down" ];
                      content = {
                        MoveFocus = "Down";
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "Up" ];
                      content = {
                        MoveFocus = "Up";
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "h" ];
                      content = {
                        MoveFocus = "Left";
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "l" ];
                      content = {
                        MoveFocus = "Right";
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "j" ];
                      content = {
                        MoveFocus = "Down";
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "k" ];
                      content = {
                        MoveFocus = "Up";
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "o" ];
                      content = {
                        FocusNextPane = _: { };
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "d" ];
                      content = {
                        Detach = _: { };
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "Space" ];
                      content = {
                        NextSwapLayout = _: { };
                      };
                    };
                  }
                  {
                    bind = _: {
                      props = [ "x" ];
                      content = {
                        CloseFocus = _: { };
                        SwitchToMode = "Normal";
                      };
                    };
                  }
                ];
              }
              {
                shared_except = _: {
                  props = [ "locked" ];
                  content = [
                    {
                      bind = _: {
                        props = [ "Ctrl a" ];
                        content = {
                          SwitchToMode = "Locked";
                        };
                      };
                    }
                    {
                      bind = _: {
                        props = [ "Ctrl q" ];
                        content = {
                          Quit = _: { };
                        };
                      };
                    }
                    {
                      bind = _: {
                        props = [ "Alt f" ];
                        content = {
                          ToggleFloatingPanes = _: { };
                        };
                      };
                    }
                    {
                      bind = _: {
                        props = [ "Alt n" ];
                        content = {
                          NewPane = _: { };
                        };
                      };
                    }
                    {
                      bind = _: {
                        props = [ "Alt i" ];
                        content = {
                          MoveTab = "Left";
                        };
                      };
                    }
                    {
                      bind = _: {
                        props = [ "Alt o" ];
                        content = {
                          MoveTab = "Right";
                        };
                      };
                    }
                    {
                      bind = _: {
                        props = [
                          "Alt h"
                          "Alt Left"
                        ];
                        content = {
                          MoveFocusOrTab = "Left";
                        };
                      };
                    }
                    {
                      bind = _: {
                        props = [
                          "Alt l"
                          "Alt Right"
                        ];
                        content = {
                          MoveFocusOrTab = "Right";
                        };
                      };
                    }
                    {
                      bind = _: {
                        props = [
                          "Alt j"
                          "Alt Down"
                        ];
                        content = {
                          MoveFocus = "Down";
                        };
                      };
                    }
                    {
                      bind = _: {
                        props = [
                          "Alt k"
                          "Alt Up"
                        ];
                        content = {
                          MoveFocus = "Up";
                        };
                      };
                    }
                    {
                      bind = _: {
                        props = [
                          "Alt ="
                          "Alt +"
                        ];
                        content = {
                          Resize = "Increase";
                        };
                      };
                    }
                    {
                      bind = _: {
                        props = [ "Alt -" ];
                        content = {
                          Resize = "Decrease";
                        };
                      };
                    }
                    {
                      bind = _: {
                        props = [ "Alt [" ];
                        content = {
                          PreviousSwapLayout = _: { };
                        };
                      };
                    }
                    {
                      bind = _: {
                        props = [ "Alt ]" ];
                        content = {
                          NextSwapLayout = _: { };
                        };
                      };
                    }
                    {
                      bind = _: {
                        props = [ "Alt p" ];
                        content = {
                          TogglePaneInGroup = _: { };
                        };
                      };
                    }
                    {
                      bind = _: {
                        props = [ "Alt Shift p" ];
                        content = {
                          ToggleGroupMarking = _: { };
                        };
                      };
                    }
                  ];
                };
              }
              {
                shared_except = _: {
                  props = [
                    "normal"
                    "locked"
                  ];
                  content = [
                    {
                      bind = _: {
                        props = [
                          "Enter"
                          "Esc"
                        ];
                        content = {
                          SwitchToMode = "Normal";
                        };
                      };
                    }
                  ];
                };
              }
              {
                shared_except = _: {
                  props = [
                    "pane"
                    "locked"
                  ];
                  content = [
                    {
                      bind = _: {
                        props = [ "Ctrl p" ];
                        content = {
                          SwitchToMode = "Pane";
                        };
                      };
                    }
                  ];
                };
              }
              {
                shared_except = _: {
                  props = [
                    "resize"
                    "locked"
                  ];
                  content = [
                    {
                      bind = _: {
                        props = [ "Ctrl n" ];
                        content = {
                          SwitchToMode = "Resize";
                        };
                      };
                    }
                  ];
                };
              }
              {
                shared_except = _: {
                  props = [
                    "scroll"
                    "locked"
                  ];
                  content = [
                    {
                      bind = _: {
                        props = [ "Ctrl s" ];
                        content = {
                          SwitchToMode = "Scroll";
                        };
                      };
                    }
                  ];
                };
              }
              {
                shared_except = _: {
                  props = [
                    "session"
                    "locked"
                  ];
                  content = [
                    {
                      bind = _: {
                        props = [ "Ctrl o" ];
                        content = {
                          SwitchToMode = "Session";
                        };
                      };
                    }
                  ];
                };
              }
              {
                shared_except = _: {
                  props = [
                    "tab"
                    "locked"
                  ];
                  content = [
                    {
                      bind = _: {
                        props = [ "Ctrl t" ];
                        content = {
                          SwitchToMode = "Tab";
                        };
                      };
                    }
                  ];
                };
              }
              {
                shared_except = _: {
                  props = [
                    "move"
                    "locked"
                  ];
                  content = [
                    {
                      bind = _: {
                        props = [ "Ctrl h" ];
                        content = {
                          SwitchToMode = "Move";
                        };
                      };
                    }
                  ];
                };
              }
              {
                shared_except = _: {
                  props = [
                    "tmux"
                    "locked"
                  ];
                  content = [
                    {
                      bind = _: {
                        props = [ "Ctrl b" ];
                        content = {
                          SwitchToMode = "Tmux";
                        };
                      };
                    }
                  ];
                };
              }
            ];
          };

          themes = with colors.withHashtag; {
            default = {
              text_unselected = {
                base = base05;
                background = base01;
                emphasis_0 = base09;
                emphasis_1 = base0C;
                emphasis_2 = base0B;
                emphasis_3 = base0F;
              };
              text_selected = {
                base = base05;
                background = base04;
                emphasis_0 = base09;
                emphasis_1 = base0C;
                emphasis_2 = base0B;
                emphasis_3 = base0F;
              };
              ribbon_selected = {
                base = base01;
                background = base0E;
                emphasis_0 = base08;
                emphasis_1 = base09;
                emphasis_2 = base0F;
                emphasis_3 = base0D;
              };
              ribbon_unselected = {
                base = base01;
                background = base05;
                emphasis_0 = base08;
                emphasis_1 = base05;
                emphasis_2 = base0D;
                emphasis_3 = base0F;
              };
              table_title = {
                base = base0E;
                background = base00;
                emphasis_0 = base09;
                emphasis_1 = base0C;
                emphasis_2 = base0B;
                emphasis_3 = base0F;
              };
              table_cell_selected = {
                base = base05;
                background = base04;
                emphasis_0 = base09;
                emphasis_1 = base0C;
                emphasis_2 = base0B;
                emphasis_3 = base0F;
              };
              table_cell_unselected = {
                base = base05;
                background = base01;
                emphasis_0 = base09;
                emphasis_1 = base0C;
                emphasis_2 = base0B;
                emphasis_3 = base0F;
              };
              list_selected = {
                base = base05;
                background = base04;
                emphasis_0 = base09;
                emphasis_1 = base0C;
                emphasis_2 = base0B;
                emphasis_3 = base0F;
              };
              list_unselected = {
                base = base05;
                background = base01;
                emphasis_0 = base09;
                emphasis_1 = base0C;
                emphasis_2 = base0B;
                emphasis_3 = base0F;
              };
              frame_selected = {
                base = base0E;
                background = base00;
                emphasis_0 = base09;
                emphasis_1 = base0C;
                emphasis_2 = base0F;
                emphasis_3 = base00;
              };
              frame_highlight = {
                base = base08;
                background = base00;
                emphasis_0 = base0F;
                emphasis_1 = base09;
                emphasis_2 = base09;
                emphasis_3 = base09;
              };
              exit_code_success = {
                base = base0B;
                background = base00;
                emphasis_0 = base0C;
                emphasis_1 = base01;
                emphasis_2 = base0F;
                emphasis_3 = base0D;
              };
              exit_code_error = {
                base = base08;
                background = base00;
                emphasis_0 = base0A;
                emphasis_1 = base00;
                emphasis_2 = base00;
                emphasis_3 = base00;
              };
              multiplayer_user_colors = {
                player_1 = base0F;
                player_2 = base0D;
                player_3 = base00;
                player_4 = base0A;
                player_5 = base0C;
                player_6 = base00;
                player_7 = base08;
                player_8 = base00;
                player_9 = base00;
                player_10 = base00;
              };
            };
          };
        };

        env.ZELLIJ_CONFIG_FILE = config."config.kdl".path;
        # constructFiles.generatedConfig = {
        #   relPath = "config.kdl";
        #   content = "${wlib.toKdl config.settings}";
        # };

        package = pkgs.zellij;
      };
    };
}
