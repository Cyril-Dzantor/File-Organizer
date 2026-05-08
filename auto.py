import os 
from pathlib import Path 
import shutil
import time
import logging
from watchdog.observers import Observer

from watchdog.events import FileSystemEventHandler

# Setup logging
log_file = Path(__file__).parent / "organizer.log"
logging.basicConfig(
    level=logging.INFO, 
    format='%(asctime)s - %(levelname)s - %(message)s',
    handlers=[
        logging.FileHandler(log_file),
        logging.StreamHandler()
    ]
)

downloads_dir = Path.home() / "Downloads"
softwares_dir = Path(r"D:\Downloaded_softwares")
text_files_dir = Path(r"D:\Downloaded_text_files")
videos_dir = Path(r"D:\Downloaded_videos")
zip_files_dir = Path(r"D:\Downloaded_zip_files")
images_dir = Path(r"D:\Downloaded_images")

def make_unique(dest, name):
    filename, extension = os.path.splitext(name)
    counter = 1
    while os.path.exists(os.path.join(dest, name)):
        name = f"{filename}_{counter}{extension}"
        counter += 1
    return name

def move(dest, entry, name):
    # Ensure the destination folder exists
    dest = Path(dest)
    dest.mkdir(parents=True, exist_ok=True)
    
    # Handle duplicates
    name = make_unique(dest, name)
    
    # Move the file
    final_path = dest / name
    try:
        shutil.move(entry, final_path)
        logging.info(f"Moved {name} to {dest}")
    except Exception as e:
        logging.error(f"Failed to move {name}: {e}")


class MoveEventHandler(FileSystemEventHandler):
    def process(self, entry):
        if os.path.isdir(entry):
            return
        
        name = os.path.basename(entry)
        name_lower = name.lower()
        
        # Classification logic
        if name_lower.endswith((".txt", ".pdf", ".docx", ".pptx")):
            move(text_files_dir, entry, name)
        elif name_lower.endswith((".exe", ".msi")):
            move(softwares_dir, entry, name)
        elif name_lower.endswith((".mp4", ".mov")):
            move(videos_dir, entry, name)
        elif name_lower.endswith((".zip", ".rar")):
            move(zip_files_dir, entry, name)
        elif name_lower.endswith((".jpg", ".jpeg", ".png")):
            move(images_dir, entry, name)

    def on_moved(self, event):
        self.process(event.dest_path)

    def on_created(self, event):
        self.process(event.src_path)

    def on_modified(self, event):
        self.process(event.src_path)

if __name__ == "__main__":
    path = downloads_dir
    event_handler = MoveEventHandler()
    observer = Observer()
    observer.schedule(event_handler, str(path), recursive=True)

    # Start the observer
    observer.start()
    print(f"Monitoring directory: {path}")

    try:
        while True:
            time.sleep(1)
    except KeyboardInterrupt:
        observer.stop()
    observer.join()