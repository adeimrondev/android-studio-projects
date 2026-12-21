import os
import numpy as np
from PIL import Image
from tqdm import tqdm

def buat_dataset_dummy(total_file=500, folder='dataset/input'):
    os.makedirs(folder, exist_ok=True)
    os.makedirs('dataset/output', exist_ok=True)
    print(f'Menyiapkan {total_file} gambar dummy di folder {folder}...')
    for i in tqdm(range(total_file), desc='Membuat Dummy'):
        arr = np.random.randint(0, 256, (600, 800, 3), dtype=np.uint8)
        img = Image.fromarray(arr, 'RGB')
        img.save(f'{folder}/img_{i:04d}.jpg', 'JPEG', quality=85)
    print('Dataset dummy siap digunakan!')

if __name__ == '__main__':
    buat_dataset_dummy(500)