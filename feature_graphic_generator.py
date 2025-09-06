#!/usr/bin/env python3
"""
Feature Graphic Generator for Daily Tips App
Creates a 1024x500 feature graphic for Google Play Store
"""

from PIL import Image, ImageDraw, ImageFont
import os

def create_feature_graphic():
    # Google Play Store feature graphic dimensions
    width, height = 1024, 500
    
    # Create a new image with gradient background
    image = Image.new('RGB', (width, height))
    draw = ImageDraw.Draw(image)
    
    # Create gradient background (light blue to darker blue)
    for i in range(height):
        # Interpolate between light blue and darker blue
        ratio = i / height
        r = int(125 + (30 - 125) * ratio)  # 125 -> 30
        g = int(199 + (144 - 199) * ratio)  # 199 -> 144
        b = int(253 + (255 - 253) * ratio)  # 253 -> 255
        color = (r, g, b)
        draw.line([(0, i), (width, i)], fill=color)
    
    # Try to load fonts, fall back to default if not available
    try:
        # Try to load system fonts
        title_font = ImageFont.truetype("/System/Library/Fonts/Helvetica.ttc", 80)
        subtitle_font = ImageFont.truetype("/System/Library/Fonts/Helvetica.ttc", 36)
        tagline_font = ImageFont.truetype("/System/Library/Fonts/Helvetica.ttc", 24)
    except:
        try:
            # Alternative font paths for different systems
            title_font = ImageFont.truetype("arial.ttf", 80)
            subtitle_font = ImageFont.truetype("arial.ttf", 36)
            tagline_font = ImageFont.truetype("arial.ttf", 24)
        except:
            # Fall back to default font
            title_font = ImageFont.load_default()
            subtitle_font = ImageFont.load_default()
            tagline_font = ImageFont.load_default()
    
    # Text content
    title_text = "Daily Tips"
    subtitle_text = "Lifestyle • Wellness • Productivity"
    tagline_text = "50+ Daily Tips to Improve Your Life"
    
    # Text colors
    title_color = (255, 255, 255)  # White
    subtitle_color = (240, 248, 255)  # Light blue-white
    tagline_color = (255, 255, 255)  # White
    
    # Calculate text positions for center alignment
    # Title
    title_bbox = draw.textbbox((0, 0), title_text, font=title_font)
    title_width = title_bbox[2] - title_bbox[0]
    title_x = (width - title_width) // 2
    title_y = 120
    
    # Subtitle
    subtitle_bbox = draw.textbbox((0, 0), subtitle_text, font=subtitle_font)
    subtitle_width = subtitle_bbox[2] - subtitle_bbox[0]
    subtitle_x = (width - subtitle_width) // 2
    subtitle_y = title_y + 100
    
    # Tagline
    tagline_bbox = draw.textbbox((0, 0), tagline_text, font=tagline_font)
    tagline_width = tagline_bbox[2] - tagline_bbox[0]
    tagline_x = (width - tagline_width) // 2
    tagline_y = subtitle_y + 60
    
    # Draw text with shadow effect
    shadow_offset = 2
    shadow_color = (0, 0, 0, 128)  # Semi-transparent black
    
    # Title with shadow
    draw.text((title_x + shadow_offset, title_y + shadow_offset), title_text, 
              fill=shadow_color, font=title_font)
    draw.text((title_x, title_y), title_text, fill=title_color, font=title_font)
    
    # Subtitle
    draw.text((subtitle_x, subtitle_y), subtitle_text, fill=subtitle_color, font=subtitle_font)
    
    # Tagline
    draw.text((tagline_x, tagline_y), tagline_text, fill=tagline_color, font=tagline_font)
    
    # Add decorative elements
    # Light bulb icon representation (simple circles and lines)
    bulb_x, bulb_y = 150, 200
    bulb_radius = 30
    
    # Draw light bulb shape
    draw.ellipse([bulb_x - bulb_radius, bulb_y - bulb_radius, 
                  bulb_x + bulb_radius, bulb_y + bulb_radius], 
                 fill=(255, 255, 100), outline=(255, 215, 0), width=3)
    
    # Bulb base
    draw.rectangle([bulb_x - 15, bulb_y + bulb_radius - 5, 
                    bulb_x + 15, bulb_y + bulb_radius + 10], 
                   fill=(200, 200, 200), outline=(150, 150, 150), width=2)
    
    # Light rays
    for i in range(8):
        angle = i * 45
        import math
        start_x = bulb_x + int((bulb_radius + 10) * math.cos(math.radians(angle)))
        start_y = bulb_y + int((bulb_radius + 10) * math.sin(math.radians(angle)))
        end_x = bulb_x + int((bulb_radius + 25) * math.cos(math.radians(angle)))
        end_y = bulb_y + int((bulb_radius + 25) * math.sin(math.radians(angle)))
        draw.line([start_x, start_y, end_x, end_y], fill=(255, 255, 150), width=3)
    
    # Add another decorative element on the right
    star_x, star_y = width - 150, 200
    star_size = 25
    
    # Draw a simple star
    points = []
    for i in range(10):
        angle = i * 36
        import math
        if i % 2 == 0:
            radius = star_size
        else:
            radius = star_size // 2
        x = star_x + int(radius * math.cos(math.radians(angle - 90)))
        y = star_y + int(radius * math.sin(math.radians(angle - 90)))
        points.append((x, y))
    
    draw.polygon(points, fill=(255, 255, 100), outline=(255, 215, 0))
    
    # Save the image
    output_path = "feature_graphic.png"
    image.save(output_path, "PNG", quality=95)
    print(f"Feature graphic saved as: {output_path}")
    print(f"Dimensions: {width}x{height} pixels")
    print("Ready for Google Play Store upload!")
    
    return output_path

if __name__ == "__main__":
    create_feature_graphic()
