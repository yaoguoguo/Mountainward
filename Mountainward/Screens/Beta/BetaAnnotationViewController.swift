import UIKit

final class BetaAnnotationViewController: DetailStackViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Beta 标注"
        addInfo("标注占位", "后续将在这里标注手脚顺序、crux、休息点和 clip 位。")
    }
}
