import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title : 'This is Calculator',
      debugShowCheckedModeBanner: false, // 배너 메시지 제거
      theme: ThemeData(
        primaryColor: Colors.red, // 기본 색상 (일반적으로 AppBar에 적용되지 않음)
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.red, // AppBar의 배경색
          foregroundColor: Colors.white, // AppBar의 텍스트 및 아이콘 색상
        ),
      ),
      home: MyWidget(),
    );
  } // build()
}  // MyApp

class MyWidget extends StatefulWidget {
  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  String sum = ''; // 계산 결과를 담을 변수
  TextEditingController value1 = TextEditingController(); // 첫번째 입력값
  TextEditingController value2 = TextEditingController(); // 두번째 입력값

  // 드롭다운 메뉴에 표시할 계산 연산자 목록
  List<String> _buttonList = ['더하기', '빼기', '곱하기', '나누기'];
  List<DropdownMenuItem<String>> _dropdownMenuItems = [];
  String? _buttonText;

  // 상태변화의 추적 시작
  @override
  void initState() {
    super.initState(); // 부모 class  initState() 함수를 실행하라
    // 위젯 초기화
    _dropdownMenuItems = _buildDropdownMenuItems(_buttonList); // 위젯 초기화 함수
    _buttonText = _dropdownMenuItems[0].value;
  }

  // 드롭다운 메뉴 아이템 리스트 생성 함수
  List<DropdownMenuItem<String>> _buildDropdownMenuItems(List<String> items) {
    return items
        .map((item) =>
        DropdownMenuItem(
          child: Text(item), // 메뉴아이템에 들어갈 텍스트
          value: item,
        ))
        .toList();
  }

  // build() - 디자인
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text('Calculator'),
        // 앱바 제목
      ),

      body: Container(
        child : Column(
          mainAxisAlignment: MainAxisAlignment.center,
          // 세로로 가운데 정렬 : Column - 여러줄 mainAxisAlignment : vertical 로 해석
          //                      Row - 여러칸 mainAxisAlignment : horizontal 로 해석
          crossAxisAlignment: CrossAxisAlignment.center, // 좌우로 정렬(가운다)
          children: [
            Padding(
              padding: EdgeInsets.all(15),  // padding : 15px 15px 15px 15px 15px
              child: Text('결과 ?: $sum'),
            ),  // 계산결과

            // value 첫번째 값
            Padding(
              padding: EdgeInsets.symmetric( horizontal: 10),  // padding:0 10px 0 10px
              child: TextField(
                keyboardType: TextInputType.number,  // 숫자 키보드
                controller: value1,  // 첫번째 입력 값 컨트롤러
                decoration: InputDecoration(
                  hintText: '첫번째 값을 입력 하세요',
                ),
              ),
            ), // val1

            // value 두번째 값
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: TextField(
                keyboardType: TextInputType.number,
                controller: value2,
                decoration: InputDecoration(
                  hintText: '두 번째 값을 입력하세요',
                ),
              ),
            ), // 두번째 값

            Padding(
              padding: EdgeInsets.all(15),
              child: ElevatedButton(
                style: ButtonStyle(
                  backgroundColor:
                  MaterialStateProperty.all(
                    Colors.amber,
                  ),
                ),
                onPressed: () {
                  setState(() {
                    // 버튼 클릭할때 상태 변경
                    try {
                      if(  value1.text.isEmpty || value2.text.isEmpty ){
                        sum = '오류:입력값이 비어 있습니다';
                        return;
                      }

                      var num1   = double.tryParse( value1.text ) ?? 0.0;
                      var num2   = double.tryParse( value2.text ) ?? 0.0;
                      var result = 0.0;
                      switch( _buttonText ) {
                        case '더하기':
                          result = num1 + num2;
                        case '빼기':
                          result = num1 - num2;
                        case '곱하기':
                          result = num1 * num2;
                        case '나누기':
                          result = num1 / num2;
                      }
                      sum = result.toString();
                    } catch(e) {
                      sum = '오류: 잘못된 입력';
                    }
                  });
                },
                child: Row(
                  mainAxisSize: MainAxisSize.min,  // 최소크기에 맞춤,
                  children: [
                    Icon(Icons.add),   // 아이콘 표시
                    Text(_buttonText!), // 현재 선택한 연산자 표시
                  ],
                ),
              ),
            ),  // 버튼

            // DropdownButton
            Padding(
              padding: EdgeInsets.all(15),
              child: DropdownButton(
                items: _dropdownMenuItems,  // 드롭다운 메뉴 아이탬들
                onChanged: (String? value) {
                  setState(() {
                    _buttonText = value; // 선택된 목록을 state 에 보낸다
                  });
                },
                value: _buttonText,  // 현재 선택된 값
                style: TextStyle( fontSize: 16, color: Colors.black),
                dropdownColor: Colors.amber[100], // 드롭다운 배경색
                // amber[100] : amber(호박) 색 밝기단계
                // <- 밝기  (shade)                                 어두운 ->
                // 100(최소), 200, 300, 400, 500(기본), 600, 700, 800, 900(최대)
                // alpha(투명도 0.0~1.0) 와 다른 의미
                underline: Container(
                  height: 2,
                  color: Colors.amber,  // 드롭다운 밑줄 색상
                ),
              ),
            ),  // DropdownButton
          ],
        ),
      ),
    );
  } //  build()
} // _MyWidgetState





