<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=\, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
    <div id="container">
        <h1>THEM MOI SACH</h1>
        <form  method="post">
            <table>
                <tbody>
                    <tr>
                        <td>Ma loai: </td>
                        <td>
                            <input type="text" name="cat_id" placeholder="varchar(5)" require>
                        </td>
                    </tr>
                    <tr>
                        <td>Ten loai: </td>
                        <td>
                            <input type="text" name="cat_name" require>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2">
                            <input type="submit" name="sm" value="Them">
                        </td>
                    </tr>
                </tbody>
            </table>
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

        // ------------------- XỬ LÝ THÊM LOẠI SÁCH -------------------
        if (isset($_POST["sm"])) { // kiểm tra nếu người dùng bấm nút Insert
            // Câu lệnh SQL thêm loại sách mới với tham số
            $sql = "insert into category(cat_id, cat_name) values(:cat_id, :cat_name)";
            // Mảng ánh xạ tham số với dữ liệu nhập từ form
            $arr = array(":cat_id" => $_POST["cat_id"], ":cat_name" => $_POST["cat_name"]);
            // Chuẩn bị và thực thi câu lệnh
            $stm = $pdh->prepare($sql);
            $stm->execute($arr);
            $n = $stm->rowCount(); // số dòng bị ảnh hưởng

            // Thông báo kết quả
            if ($n > 0) echo "Đã thêm $n loại ";
            else echo "Lỗi thêm ";
        }

        // ------------------- LẤY DANH SÁCH LOẠI SÁCH -------------------
        $stm = $pdh->prepare("select * from category");
        $stm->execute();
        $rows = $stm->fetchAll(PDO::FETCH_ASSOC); // lấy tất cả kết quả dưới dạng mảng kết hợp
        
        ?>
        <h1>DANH SACH HIEN THI</h1>
            <table border="1px">
                <tbody>
                    <tr>
                        <th>STT</th>
                        <th>Ma loai</th>
                        <th>Ten loai</th>
                        <th>Thao tac</th>
                    </tr>
                    <?php
                    $i=0;
                    foreach ($rows as $key => $value) {
                        $i++;
                    
                    ?>
                    <tr>
                        <td ><?php echo $i ?></td>
                        <td>   <?php echo $value["cat_id"] ?> </td>
                        <td><?php echo $value["cat_name"] ?></td>
                        <td>
                            <a href="8_3.php?cat_id=<?php echo $value["cat_id"] ?>" onclick="return confirm('Ban co chac chan muon xoa loai nay?');">Xoa</a>
                            <a href="">Sua</a>
                        </td>
                    </tr>
                    <?php } ?>
                </tbody>
            </table>  
        <?php
        // ------------------- LẤY MÃ LOẠI CẦN XÓA -------------------
        $cat_id = isset($_GET["cat_id"]) ? $_GET["cat_id"] : ""; 
        // Lấy tham số 'cat_id' từ URL, nếu không có thì gán rỗng

        // ------------------- CÂU LỆNH SQL XÓA -------------------
        $sql = "delete from category where cat_id = :cat_id"; 
        // Câu lệnh SQL có tham số :cat_id
        $arr = array(":cat_id" => $cat_id); 
        // Mảng ánh xạ tham số với giá trị lấy từ URL

        // ------------------- THỰC THI CÂU LỆNH -------------------
        $stm = $pdh->prepare($sql); // Chuẩn bị câu lệnh
        $stm->execute($arr);        // Thực thi với mảng tham số
        $n = $stm->rowCount();      // Số dòng bị ảnh hưởng (số bản ghi xóa được)

        // ------------------- THÔNG BÁO KẾT QUẢ -------------------
        if ($n > 0) 
            $thongbao = "Đã xóa $n loại sách!"; // Nếu có dòng bị xóa
        else 
            $thongbao = "Lỗi xóa!";             // Nếu không có dòng nào bị xóa   
        ?>
            
</body>
</html>