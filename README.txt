Ⅰ. 구현 명세서(SPR~.md 파일)

Ⅱ. kickboard-web.zip 웹앱 압축파일

- 압축풀기 후, 최상위 폴더(kickboard-web) 에서 powershell 열기,
`.\gradlew.bat bootRun` 하여 포트 8080에서 정상 마운트 되는 것 확인.

Ⅲ. 다이어그램 폴더(svg + png)
1. 전체 아키텍처 개략도(Package Diagram) : Ove~.svg||.png
2. 서비스 계층 내부 클래스 투시도(Class Diagram) : Serv~.svg||.png
3. 핵심 기능 실행 시퀀스 다이어그램(Sequence Diagram) : Sequ~.svg||.png

다이어그램은 명세서에 나타난 구조 기반으로 StarUML 통해서 직접 제작.
svg가 폰트가 깨질 경우, 흰 바탕에서 .png 파일 사용할 수 있도록 함.

JDBC 우선 활용 후, JT · JPA 심화는 아직은 적용하지 않는 방향으로 진행하였음.