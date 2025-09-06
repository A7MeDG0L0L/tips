#!/usr/bin/env python3
"""
Modern Feature Graphic Generator for Daily Tips App
Creates a 1024x500 feature graphic with modern design for Google Play Store
"""

from PIL import Image, ImageDraw, ImageFont
import math

def create_modern_feature_graphic():
    # Google Play Store feature graphic dimensions
    width, height = 1024, 500
    
    # Create a new image with modern gradient background
    image = Image.new('RGB', (width, height))
    draw = ImageDraw.Draw(image)
    
    # Modern gradient background (blue to purple)
    for i in range(width):
        ratio = i / width
        # Blue to purple gradient
        r = int(60 + (147 - 60) * ratio)   # 60 -> 147
        g = int(130 + (51 - 130) * ratio)  # 130 -> 51
        b = int(246 + (234 - 246) * ratio) # 246 -> 234
        color = (r, g, b)
        draw.line([(i, 0), (i, height)], fill=color)
    
    # Add subtle overlay pattern
    for i in range(0, width, 50):
        for j in range(0, height, 50):
            draw.ellipse([i-5, j-5, i+5, j+5], fill=(255, 255, 255, 20))
    
    # Try to load fonts
    try:
        title_font = ImageFont.truetype("/System/Library/Fonts/Helvetica.ttc", 90)
        subtitle_font = ImageFont.truetype("/System/Library/Fonts/Helvetica.ttc", 32)
        tagline_font = ImageFont.truetype("/System/Library/Fonts/Helvetica.ttc", 28)
        features_font = ImageFont.truetype("/System/Library/Fonts/Helvetica.ttc", 20)
    except:
        try:
            title_font = ImageFont.truetype("arial.ttf", 90)
            subtitle_font = ImageFont.truetype("arial.ttf", 32)
            tagline_font = ImageFont.truetype("arial.ttf", 28)
            features_font = ImageFont.truetype("arial.ttf", 20)
        except:
            title_font = ImageFont.load_default()
            subtitle_font = ImageFont.load_default()
            tagline_font = ImageFont.load_default()
            features_font = ImageFont.load_default()
    
    # Text content
    title_text = "Daily Tips"
    subtitle_text = "Transform Your Life One Tip at a Time"
    
    # Features list
    features = [
        "💡 50+ Life-Changing Tips",
        "❤️ Save Your Favorites", 
        "📱 Works Offline",
        "🔄 Fresh Tips Daily"
    ]
    
    # Text colors
    title_color = (255, 255, 255)
    subtitle_color = (230, 245, 255)
    feature_color = (255, 255, 255)
    
    # Calculate positions
    # Title
    title_bbox = draw.textbbox((0, 0), title_text, font=title_font)
    title_width = title_bbox[2] - title_bbox[0]
    title_x = (width - title_width) // 2
    title_y = 80
    
    # Subtitle
    subtitle_bbox = draw.textbbox((0, 0), subtitle_text, font=subtitle_font)
    subtitle_width = subtitle_bbox[2] - subtitle_bbox[0]
    subtitle_x = (width - subtitle_width) // 2
    subtitle_y = title_y + 110
    
    # Draw title with glow effect
    glow_offset = 3
    glow_color = (100, 150, 255, 100)
    
    # Create glow effect by drawing text multiple times with offsets
    for offset in range(1, glow_offset + 1):
        for dx in [-offset, 0, offset]:
            for dy in [-offset, 0, offset]:
                if dx != 0 or dy != 0:
                    draw.text((title_x + dx, title_y + dy), title_text, 
                             fill=glow_color, font=title_font)
    
    # Draw main title
    draw.text((title_x, title_y), title_text, fill=title_color, font=title_font)
    
    # Draw subtitle
    draw.text((subtitle_x, subtitle_y), subtitle_text, fill=subtitle_color, font=subtitle_font)
    
    # Draw features in two columns
    feature_start_y = subtitle_y + 80
    left_column_x = 180
    right_column_x = width - 350
    
    for i, feature in enumerate(features):
        if i < 2:
            x_pos = left_column_x
            y_pos = feature_start_y + (i * 40)
        else:
            x_pos = right_column_x
            y_pos = feature_start_y + ((i - 2) * 40)
        
        draw.text((x_pos, y_pos), feature, fill=feature_color, font=features_font)
    
    # Add modern geometric shapes as decoration
    # Left side - circle pattern
    circle_x, circle_y = 80, 180
    for i in range(3):
        radius = 15 + i * 8
        alpha = 100 - i * 30
        # Create a temporary image for transparency
        circle_img = Image.new('RGBA', (radius*4, radius*4), (0, 0, 0, 0))
        circle_draw = ImageDraw.Draw(circle_img)
        circle_draw.ellipse([radius, radius, radius*3, radius*3], 
                           fill=(255, 255, 255, alpha))
        # Paste with transparency
        image.paste(circle_img, (int(circle_x - radius*2), int(circle_y - radius*2)), circle_img)
    
    # Right side - triangle pattern
    triangle_x, triangle_y = width - 80, 180
    triangle_size = 30
    
    # Draw triangles
    for i in range(2):
        offset = i * 25
        points = [
            (triangle_x - triangle_size + offset, triangle_y + triangle_size),
            (triangle_x + offset, triangle_y - triangle_size),
            (triangle_x + triangle_size + offset, triangle_y + triangle_size)
        ]
        alpha = 120 - i * 40
        # Create triangle with transparency
        triangle_img = Image.new('RGBA', (triangle_size*3, triangle_size*3), (0, 0, 0, 0))
        triangle_draw = ImageDraw.Draw(triangle_img)
        # Adjust points for the temporary image
        adjusted_points = [(p[0] - triangle_x + triangle_size*1.5, p[1] - triangle_y + triangle_size*1.5) for p in points]
        triangle_draw.polygon(adjusted_points, fill=(255, 255, 255, alpha))
        image.paste(triangle_img, (int(triangle_x - triangle_size*1.5), int(triangle_y - triangle_size*1.5)), triangle_img)
    
    # Add app icon placeholder (if logo exists, we could incorporate it)
    icon_size = 60
    icon_x, icon_y = 50, 50
    
    # Create a rounded rectangle for app icon placeholder
    icon_img = Image.new('RGBA', (icon_size, icon_size), (0, 0, 0, 0))
    icon_draw = ImageDraw.Draw(icon_img)
    
    # Draw rounded rectangle
    corner_radius = 12
    icon_draw.rounded_rectangle([0, 0, icon_size, icon_size], 
                               radius=corner_radius, 
                               fill=(255, 255, 255, 200),
                               outline=(255, 255, 255, 255),
                               width=2)
    
    # Add simple icon content (lightbulb symbol)
    bulb_center_x, bulb_center_y = icon_size // 2, icon_size // 2
    bulb_radius = 12
    icon_draw.ellipse([bulb_center_x - bulb_radius, bulb_center_y - bulb_radius - 5,
                       bulb_center_x + bulb_radius, bulb_center_y + bulb_radius - 5],
                      fill=(255, 200, 50), outline=(255, 150, 0), width=2)
    
    # Bulb base
    icon_draw.rectangle([bulb_center_x - 6, bulb_center_y + bulb_radius - 8,
                         bulb_center_x + 6, bulb_center_y + bulb_radius],
                        fill=(150, 150, 150), outline=(100, 100, 100))
    
    image.paste(icon_img, (icon_x, icon_y), icon_img)
    
    # Save the image
    output_path = "google_play_assets/feature_graphic_modern.png"
    image.save(output_path, "PNG", quality=95)
    print(f"Modern feature graphic saved as: {output_path}")
    print(f"Dimensions: {width}x{height} pixels")
    print("Ready for Google Play Store upload!")
    
    return output_path

if __name__ == "__main__":
    create_modern_feature_graphic()
