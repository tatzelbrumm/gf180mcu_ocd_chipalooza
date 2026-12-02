# wrapper_labels.py <slot16_wrapper.gds>: each label with the pin shape under it (h-harness, run 8)
import sys, klayout.db as k
ly = k.Layout(); ly.read(sys.argv[1]); c = ly.top_cell(); out = []
for li in ly.layer_indexes():
    i = ly.get_info(li)
    for s in c.shapes(li).each():
        if s.is_text(): out.append((s.text_string, f"{i.layer}/{i.datatype}", f"{s.dtext.x:.3f},{s.dtext.y:.3f}"))
for o in sorted(out): print(*o)
