<?php
    $url = " http://thethao.vnexpress.net/";
    $content = file_get_contents($url);
    if ($content !== false){
        echo "Đọc được trang web. <br/>";
        $patten = '/<h3\s+class=["\']tile-news["\'][^>]*>(.*?)<\/h3>/is';
        preg_match_all($patten, $content, $arr);
    }
        if(!empty($arr[0])) {
            $i=0;
        ?>
        <table width=100% border=1 callspacing=0 cellpadding=5>
            <tr>
                <td>STT</td>
                <td>Nội dung</td>
            </tr>
            <?php
                foreach ($arr[0] as $h3Content){
                    echo "<tr><td>" . $i++ . "</td></tr>" . (htmlspecialchars($h3Content));
                } 
            }else{
                    echo "Không tìm thấy các thẻ <h3 class=\'title-news\'></h3>";
                }
            echo "</td><table></table>"
            ?>
            