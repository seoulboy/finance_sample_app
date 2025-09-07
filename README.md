<img src="https://velog.velcdn.com/images/devapploper/post/628054e8-8399-4aeb-818c-ae564af23257/image.png" width="600"/>

# 소개

Swift, UIKit을 사용해서 만든 샘플 핀테크 iOS 앱입니다.

MockData에서 불러온 자산 데이터를 리스트로 보여주며, 자산 비중과 구성을 한눈에 볼 수 있게 UI로 제공합니다.  

MVVM-C 아키텍처를 기반으로 설계되었으며, UIKit, SnapKit을 사용해 구현되었습니다.

---

## 사용한 기술 스택

- Architecture: MVVM-C
- Reactive Programming: Vanila Swift 
- UI Layout: SnapKit
- Persistence: UserDefault

---

## 실행 방법

1. 터미널에 다음 커멘드 입력: `git clone https://github.com/seoulboy/finance_sample_app.git`
2. 프로젝트 루트 폴더의 `finance_sample_app.xcodeproj` 실행
3. 시뮬레이터 연결 후 Xcode Run

---

## 향후 개선사항

1. 네트워크 로직 분리
-  작은 앱이고, 네트워크 호출을 하지 않기에 네트워크 레이어를 별도로 구현하지 않고 ViewModel내에서 목데이터를 로드하고 있습니다. 규모에 따라 관심사의 분리와 유지보수성과 확장성을 위해 이를 담당하는 클래스를 생성하고 네트워크 로직 분리가 필요합니다.

2. 반응형 프로그래밍 프레임워크 도입
- UI 구성을 좀 더 편리하게 도와주는 헬퍼 프레임워크인 SnapKit을 제외하고 다른 프레임워크를 사용하지 않고 있습니다. Combine이나 RxSwift와 같은 반응형 프로그래밍 프레임워크를 MVVVM 아키텍처와 사용하는 것이 일반적이고 이를 이용하여 구현할 수도 있었지만, 작은 샘플 앱이기에 바닐라 Swift로 반응형 프로그래밍과 유사한 동작을 구현했습니다. 실제 프로젝트에서는 상황에 따라 스레드 관리, 선언형 프로그래밍, 함수형 프로그래밍 등의 이점을 위해 Combine 혹은 RxSwift와 같은 프레임워크를 사용하는 것이 유지보수 측면에서 더 좋은 선택이 될 수 있습니다.

3. 아키텍처 설계 및 변경
- MVVM은 데이터, 비즈니스 로직, 그리고 뷰를 분리하는 아키텍처로, 작은 규모의 앱에 적합합니다. 하지만 큰 규모의 앱에서는 비즈니스 로직뿐만이 아니라 네트워크나 로컬 DB 접근 등의 로직 또한 고려해야하며, 이를 위해 유지보수가 용이한 방향으로 설계된 아키텍처를 도입하는 것이 장기적인 관점에서 애플리케이션에 긍정적인 효과를 낼 수 있습니다.

