import os
import zipfile
from PIL import Image

def zip_to_pdf(zip_folder, output_folder):
    # Create output folder if it doesn't exist
    os.makedirs(output_folder, exist_ok=True)

    # Loop through all files in zip folder
    for file in os.listdir(zip_folder):
        if file.endswith(".zip"):
            zip_path = os.path.join(zip_folder, file)
            extract_path = os.path.join(zip_folder, file.replace(".zip", ""))

            # Extract zip
            with zipfile.ZipFile(zip_path, 'r') as zip_ref:
                zip_ref.extractall(extract_path)

            # Get all image files
            images = sorted([
                os.path.join(extract_path, img)
                for img in os.listdir(extract_path)
                if img.lower().endswith((".png", ".jpg", ".jpeg"))
            ])

            if not images:
                print(f"No images found in {file}")
                continue

            # Open images
            image_list = []
            for img_path in images:
                img = Image.open(img_path).convert("RGB")
                image_list.append(img)

            # Save as PDF
            pdf_name = file.replace(".zip", ".pdf")
            pdf_path = os.path.join(output_folder, pdf_name)

            image_list[0].save(
                pdf_path,
                save_all=True,
                append_images=image_list[1:]
            )

            print(f"Created PDF: {pdf_path}")

if __name__ == "__main__":
    # <-- Paste your folder paths here
    zip_folder = r"."       # Folder containing all zip files
    output_folder = r"."   # Folder to save PDFs

    zip_to_pdf(zip_folder, output_folder)