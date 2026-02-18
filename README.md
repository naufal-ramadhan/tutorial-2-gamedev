# Tutorial 2 Game-dev
Nama = Muhammad Naufal Ramadhan

NPM = 2306241700

## Latihan: Playtest

1. Apa saja pesan *log* yang dicetak pada panel **Output**?
   * Pesan yang dicetak adalah `Platform initialized`
2. Coba gerakkan landasan ke batas area bawah, lalu gerakkan kembali ke atas hingga hampir menyentuh batas atas. Apa saja pesan *log* yang dicetak pada panel **Output**?
   * Ketika pesawat melewati batas atasnya, pesan log yang dicetak adalah `Reached objective!`
3. Buka *scene* `MainLevel` dengan tampilan *workspace* **2D**. Apakah lokasi *scene* `ObjectiveArea` memiliki kaitan dengan pesan *log* yang dicetak pada panel **Output** pada percobaan sebelumnya?
   * Ya ada, ketika `BlueShip` mencapai `ObjectiveArea` atau lebih tepatnya ketika memasuki area nya, dia akan mencetak pesan log `Reached objective!`. Hal ini dapat dilihat lebih jelas di fungsi `func _on_ObjectiveArea_body_entered` pada `ObjectiveArea`.
  
## Memanipulasi Node dan Scene

1. *Scene* `BlueShip` dan `StonePlatform` sama-sama memiliki sebuah *child node* bertipe `Sprite2D`. Apa fungsi dari *node* bertipe `Sprite2D`?
* Sprite2D berfungsi untuk menampilkan tekstur 2D di dalam scene.
2. *Root node* dari *scene* `BlueShip` dan `StonePlatform` menggunakan tipe yang berbeda. `BlueShip` menggunakan tipe `RigidBody2D`, sedangkan `StonePlatform` menggunakan tipe `StaticBody2D`. Apa perbedaan dari masing-masing tipe *node*?
* Untuk RigidBody2D, ini tipe node yang dinamis. Node ini dipengaruhi oleh hukum fisika simulasi, seperti gravitasi. Jika game dijalankan, ia akan jatuh ke bawah karena gravitasi, seperti yang a lihat pada BlueShip ketika game dijalankan.
* Sedangkan StaticBody2D, ini adalah tipe node untuk objek yang tidak bergerak. Objek ini tidak akan terpengaruh oleh gravitasi atau gaya lain, tetapi objek lain dapat bertumbukan dengannya.
3. Ubah nilai atribut **Mass** pada tipe `RigidBody2D` secara bebas di *scene* `BlueShip`, lalu coba jalankan *scene* `MainLevel`. Apa yang terjadi?
* Secara visual tidak terlihat ada perbedaan walaupun sudah saya set ke 1000Kg, tapi berdasarkan dokumentasi yang saya baca, seharusnya ia dapat mempengaruhi efek dari hukum fisika yang diterapkan, contohnya ketika terjadi collision antar node.
4. Ubah nilai atribut **Disabled** milik *node* `CollisionShape2D` pada *scene* `StonePlatform`, lalu coba jalankan *scene* `MainLevel`. Apa yang terjadi?
* Ketika atribut Disabled pada CollisionShape2D di StonePlatform diaktifkan, ketika dijalankan simulasinya, BlueShip tidak akan bisa mendarat di atas StonePlatform dan akan jatuh melewatinya seolah-olah platform tersebut tidak ada.  Hal ini karena Godot menganggap objek tersebut tidak memiliki bentuk fisik, jadi objek lain tidak bisa mendeteksi tabrakan dengannya.
5. Pada *scene* `MainLevel`, coba manipulasi atribut **Position**, **Rotation**, dan **Scale** milik *node* `BlueShip` secara bebas. Apa yang terjadi pada visualisasi `BlueShip` di *Viewport*?
* Dengan Memanipulasi atribut-atribut tersebut akan mengubah transformasi dari BlueShip di dalam scene MainLevel pada saat BlueShip diload, ketika dijalankan ini adalah efek nya:
   * Position: Mengubah posisi BlueShip di sumbu X dan Y.
   * Rotation: Memutar BlueShip searah atau berlawanan arah jarum jam.
   * Scale: Mengubah ukuran BlueShip, bisa membuatnya lebih besar atau lebih kecil.
6. Pada *scene* `MainLevel`, perhatikan nilai atribut **Position** *node* `PlatformBlue`, `StonePlatform`, dan `StonePlatform2`. Mengapa nilai **Position** *node* `StonePlatform` dan `StonePlatform2` tidak sesuai dengan posisinya di dalam *scene* (menurut **Inspector**) namun visualisasinya berada di posisi yang tepat?
* Ini terjadi karena StonePlatform dan StonePlatform2 adalah child node dari PlatformBlue. Nilai Position yang ditampilkan di Inspector untuk StonePlatform dan StonePlatform2 adalah posisi relatif terhadap parent nodenya, yang mana pada kasus ini adalah PlatformBlue, bukan posisi global di dalam scene. Jadi Nilai Posisi yang ada di Inspector adalah Posisi didalam Node PlatformBlue.