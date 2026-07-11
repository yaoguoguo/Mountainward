import CoreData
import UIKit

final class BetaDetailViewController: DetailStackViewController {
    private let note: NSManagedObject

    init(note: NSManagedObject) {
        self.note = note
        super.init(nibName: nil, bundle: nil)
        title = note.stringValue("title")
    }

    required init?(coder: NSCoder) { nil }

    override func viewDidLoad() {
        super.viewDidLoad()
        addInfo("文字 Beta", note.stringValue("text"))
        addInfo("图片/视频", "已预留本地 Photos identifier 展示区域。")
        addInfo("下一次实验", note.stringValue("nextExperiment"))
    }
}
