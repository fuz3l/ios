
import UIKit
import CoreData

class HomeViewController: UIViewController, UICollectionViewDataSource {

    @IBOutlet weak var txtName: UITextField!
    @IBOutlet weak var txtEnrollment: UITextField!
    @IBOutlet weak var txtEmail: UITextField!
    @IBOutlet weak var segCourse: UISegmentedControl!
    @IBOutlet weak var sliderMarks: UISlider!
    @IBOutlet weak var lblMarks: UILabel!
    @IBOutlet weak var switchStatus: UISwitch!
    @IBOutlet weak var collectionView: UICollectionView!

    var students: [Student] = []
    let context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext

    override func viewDidLoad() {
        super.viewDidLoad()
        collectionView.dataSource = self
        fetchStudents()
    }

    @IBAction func marksChanged(_ sender: UISlider) {
        lblMarks.text = "\(Int(sender.value))"
    }

    // SAVE
    @IBAction func addStudent(_ sender: UIButton) {

        let s = Student(context: context)

        s.name = txtName.text
        s.enrollment = txtEnrollment.text
        s.email = txtEmail.text
        s.course = segCourse.titleForSegment(at: segCourse.selectedSegmentIndex)
        s.marks = Int32(sliderMarks.value)
        s.status = switchStatus.isOn

        try? context.save()

        fetchStudents()
    }

    // FETCH
    func fetchStudents() {
        let request: NSFetchRequest<Student> = Student.fetchRequest()
        students = (try? context.fetch(request)) ?? []
        collectionView.reloadData()
    }

    // COLLECTION VIEW
    func collectionView(_ collectionView: UICollectionView,
                        numberOfItemsInSection section: Int) -> Int {
        return students.count
    }

    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {

        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: "cell", for: indexPath)

        let s = students[indexPath.row]

        let label = UILabel(frame: CGRect(x: 5, y: 5, width: 180, height: 100))
        label.numberOfLines = 0
        label.text = "\(s.name ?? "")\n\(s.enrollment ?? "")\n\(s.course ?? "")\nMarks: \(s.marks)"

        cell.contentView.subviews.forEach { $0.removeFromSuperview() }
        cell.contentView.addSubview(label)

        return cell
    }
}
