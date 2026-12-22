"""kitty watcher: plays the configured background images as an animation."""
from itertools import count

from kitty.fast_data_types import add_timer, get_options

FRAME_SECONDS = 0.14  # the GIF's own frame delay


def on_load(boss, data):
    ticks = count(1)

    def next_frame(timer_id=None):
        frames = len(get_options().background_image or ())
        windows = tuple(tm.os_window_id for tm in boss.all_tab_managers)
        if frames > 1 and windows:
            boss.set_background_image(None, windows, False, None, global_index=next(ticks) % frames)

    add_timer(next_frame, FRAME_SECONDS, True)
