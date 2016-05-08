# PIL 图像处理库

Python Image Library

我们可以使用 Pillow, 一个 PIL 的分支

## open

    from PIL import Image
    img = Image.open('image.jpg')

## save

    img.save("save.jpg")
    img.save("save.png")
    
自动转换格式

## 获取 exif 信息

    from PIL import ExifTags 
    exif = {
        ExifTags.TAGS[k]: v
        for k, v in im._getexif().items()
        if k in ExifTags.TAGS
    }
    
假设想知道拍照时间, 则需要取 `exif["DateTimeDigitized"]`

## 转成灰度图

    pil_im = Image.open('empire.jpg').convert('L')
    


## 参考

* <http://www.ituring.com.cn/tupubarticle/2024>
* <http://www.cnblogs.com/wei-li/archive/2012/04/19/2456725.html>
    
 
