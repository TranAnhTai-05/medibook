export interface Area {
  x: number;
  y: number;
  width: number;
  height: number;
}

/**
 * Tải ảnh và chờ onload
 */
function createImage(url: string): Promise<HTMLImageElement> {
  return new Promise((resolve, reject) => {
    const image = new Image();
    image.addEventListener('load', () => resolve(image));
    image.addEventListener('error', (error) => reject(error));
    // Cho phép cross-origin nếu từ Unsplash hoặc link ngoài
    image.setAttribute('crossOrigin', 'anonymous');
    image.src = url;
  });
}

/**
 * Cắt ảnh theo toạ độ pixelCrop và nén về kích thước mong muốn qua Canvas
 * Xuất data URL JPEG chất lượng 0.8 để tối ưu dung lượng localStorage
 */
export async function getCroppedImg(
  imageSrc: string,
  pixelCrop: Area,
  outputWidth = 400,
  outputHeight = 400,
  quality = 0.8
): Promise<string> {
  const image = await createImage(imageSrc);
  const canvas = document.createElement('canvas');
  canvas.width = outputWidth;
  canvas.height = outputHeight;
  const ctx = canvas.getContext('2d');

  if (!ctx) {
    throw new Error('Không thể khởi tạo Canvas 2D context');
  }

  // Khử răng cưa và làm mịn hình ảnh
  ctx.imageSmoothingEnabled = true;
  ctx.imageSmoothingQuality = 'high';

  // Vẽ vùng đã cắt lên canvas theo kích thước output
  ctx.drawImage(
    image,
    pixelCrop.x,
    pixelCrop.y,
    pixelCrop.width,
    pixelCrop.height,
    0,
    0,
    outputWidth,
    outputHeight
  );

  return canvas.toDataURL('image/jpeg', quality);
}
