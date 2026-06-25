package image;

import java.awt.Graphics;
import java.awt.Image;
import javax.swing.ImageIcon;
import javax.swing.JPanel;

public class JPanelBackground extends JPanel {
    private Image image;
    
    public JPanelBackground() {
        // Ganti 'background.jpg' dengan nama file gambar Anda
        image = new ImageIcon(getClass().getResource("/image/Pinterest.jpg")).getImage();
    }
    
    protected void paintComponent(Graphics g) {
        super.paintComponent(g);
        // Menggambar gambar agar menutupi seluruh panel
        g.drawImage(image, 0, 0, getWidth(), getHeight(), this);
    }
}


