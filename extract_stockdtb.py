import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent))
from Library import OcBootImageLib as b

boot = Path(r'C:\Users\denis\Projects\citrus-boot.img').read_bytes()
d = b.stock_dtbs(boot, b'')
out = Path(r'out\citrus\dump\dtb\stock.dtb')
out.parent.mkdir(parents=True, exist_ok=True)
out.write_bytes(d)
print('stock.dtb', len(d))