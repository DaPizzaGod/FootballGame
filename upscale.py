from PIL import Image
import sys 

scale_factor = 6

for i in sys.argv:
    if i == "upscale.py":
        continue

    im = Image.open(i)
    new_im = im.resize((im.size[0] * scale_factor,im.size[1] * scale_factor),
                       resample=Image.Resampling.NEAREST)
    print(im.size)
    print(new_im.size)

    new_im.save("upscaled_" + i)




