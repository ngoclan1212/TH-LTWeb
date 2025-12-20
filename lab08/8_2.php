<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tim kiem thong tin sach</title>
</head>
<body>
    <div id=container>
        <h1>TIM KIEM THONG TIN SACH</h1>
        <form action method="GET"> 
            <hr>
            <input type="text" name="SearchName" placeholder="tu dien,ten,...">
            <input type="submit" name="btn" value="Tim">
        </form>
    </div>
    <?php
    // ------------------- KẾT NỐI CSDL -------------------
    try {
        // Tạo đối tượng PDO kết nối đến database 'bookstore' với user 'root'
        $pdh = new PDO("mysql:host=localhost; dbname=bookstore", "root", "");
        // Thiết lập bộ mã UTF-8 để hiển thị tiếng Việt đúng
        $pdh->query("set names 'utf8'");
    } catch (Exception $e) {
        // Nếu kết nối thất bại thì báo lỗi và dừng chương trình
        echo $e->getMessage();
        exit;
    }

    // ------------------- TRUY VẤN SELECT -------------------
    $search = "a"; // từ khóa tìm kiếm
    $sql = "select * from publisher where pub_name like :ten"; // câu lệnh SQL có tham số
    $stm = $pdh->prepare($sql); // chuẩn bị câu lệnh
    $stm->bindValue(":ten", "%$search%"); // gán giá trị cho tham số :ten
    $stm->execute(); // thực thi câu lệnh
    $rows = $stm->fetchAll(PDO::FETCH_ASSOC); // lấy tất cả kết quả dưới dạng mảng kết hợp

    // In kết quả ra màn hình
    echo "<pre>";
    print_r($rows); // hiển thị mảng kết quả
    echo "</pre>";
    echo "<hr>";
    ?>
</body>
</html>