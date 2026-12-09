import 'package:flutter/material.dart';
import 'FirstPage.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // テーマカラー
  static const Color mainColor = Color(0xFF426B50);

  // メニューカード
  Widget menuCard(
    BuildContext context,
    String title,
    String description,
    IconData icon,
    Color color,
  ) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$title の画面は準備中です')),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 32, color: color),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                description,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 準備中の画面を案内
  void _showComingSoon(BuildContext context, String title) {
    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$title は準備中です')),
    );
  }

  // ログアウト確認
  void _showLogoutDialog(BuildContext context) {
    Navigator.pop(context);

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('ログアウト'),
          content: const Text('ログアウトしてもよろしいですか？'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('キャンセル'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('ログアウト処理は未実装です'),
                  ),
                );
              },
              child: const Text('ログアウト'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8F6),

      // ヘッダー
      appBar: AppBar(
        title: const Text(
          'おもいで日記',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFE8F0E8),
        foregroundColor: mainColor,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.account_circle_outlined),
          ),
        ],
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [

            // ユーザー情報
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(
                color: Color(0xFF426B50),
              ),
              accountName: const Text('ユーザー名'),
              accountEmail: const Text('example@email.com'),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(
                  Icons.person,
                  size: 40,
                  color: Color(0xFF426B50),
                ),
              ),
              onDetailsPressed: () {
                _showComingSoon(context, 'ユーザー情報');
              },
            ),

            // ホーム
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('ホーム'),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            const Divider(),

            // メイン機能
            const Padding(
              padding: EdgeInsets.only(left: 16, top: 8),
              child: Text(
                'メインメニュー',
                style: TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.bold,
                ),
              ),
            ),

            ListTile(
              leading: const Icon(Icons.location_on),
              title: const Text('旅行先の登録・一覧'),
              onTap: () {
                _showComingSoon(context, '旅行先の登録');
              },
            ),

            ListTile(
              leading: const Icon(Icons.flag),
              title: const Text('日本一周・都道府県めぐり'),
              onTap: () {
                _showComingSoon(context, '日本一周');
              },
            ),

            ListTile(
              leading: const Icon(Icons.calendar_month),
              title: const Text('旅行スケジュール・AI相談'),
              onTap: () {
                _showComingSoon(context, '旅行プラン');
              },
            ),

            ListTile(
              leading: const Icon(Icons.bar_chart),
              title: const Text('旅行の統計'),
              onTap: () {
                _showComingSoon(context, '旅行の統計');
              },
            ),

            const Divider(),

            // アカウント関連
            const Padding(
              padding: EdgeInsets.only(left: 16, top: 8),
              child: Text(
                'アカウント',
                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            ListTile(
              leading: const Icon(Icons.manage_accounts),
              title: const Text('ユーザー情報・設定'),
              onTap: () {
                _showComingSoon(context, 'ユーザー設定');
              },
            ),

            ListTile(
              leading: const Icon(
                Icons.logout,
                color: Colors.red,
              ),
              title: const Text(
                'ログアウト',
                style: TextStyle(color: Colors.red),
              ),
              onTap: () {
                _showLogoutDialog(context);
              },
            ),
          ],
        ),
      ),


      // ホーム画面
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // タイトル
              const Text(
                '〇〇さん、おかえりなさい！',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: mainColor,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                'あなたの旅の記録を振り返ろう。',
                style: TextStyle(
                  color: Colors.grey[600],
                ),
              ),

              const SizedBox(height: 24),

              // 地図エリア
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '旅行マップ',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Icon(
                            Icons.map_outlined,
                            color: mainColor,
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      Container(
                        height: 360,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: const Color(0xFFDCE9E0),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.map,
                              size: 55,
                              color: mainColor,
                            ),
                            SizedBox(height: 8),
                            Text(
                              '旅行先の地図を表示',
                              style: TextStyle(
                                color: mainColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '登録した場所にピンが表示されます',
                              style: TextStyle(
                                fontSize: 12,
                                color: mainColor,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        '訪問した場所を地図から振り返ろう！',
                        style: TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // 機能一覧
              const Text(
                '旅行を楽しむ',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 2.00,
                children: [
                  menuCard(
                    context,
                    '旅行先の登録',
                    '場所を記録・管理',
                    Icons.location_on,
                    Colors.blue,
                  ),
                  menuCard(
                    context,
                    '日本一周',
                    '都道府県の訪問状況',
                    Icons.flag,
                    Colors.orange,
                  ),
                  menuCard(
                    context,
                    '旅行プラン',
                    'AIで計画・相談',
                    Icons.calendar_month,
                    Colors.deepPurple,
                  ),
                  menuCard(
                    context,
                    '旅行の統計',
                    '頻度・場所を分析',
                    Icons.bar_chart,
                    Colors.teal,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

