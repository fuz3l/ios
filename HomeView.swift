
import UIKit
import CoreData

class HomeViewController: UIViewController, UICollectionViewDataSource {

    @IBOutlet weak var collectionview: UICollectionView!
    @IBOutlet weak var switchstatus: UISwitch!
    @IBOutlet weak var markslabel: UILabel!
    @IBOutlet weak var markslider: UISlider!
    @IBOutlet weak var txtname: UITextField!
    @IBOutlet weak var txten: UITextField!
    @IBOutlet weak var txtemail: UITextField!
    @IBOutlet weak var segcourse: UISegmentedControl!

    var student: [Student] = []
    var context: NSManagedObjectContext!

    override func viewDidLoad() {
        super.viewDidLoad()

        context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext

        collectionview.dataSource = self

        // SLIDER SETTINGS
        markslider.minimumValue = 0
        markslider.maximumValue = 100
        markslider.value = 0

        markslabel.text = "Marks: 0"

        fetchstudent()
    }

    // MARKS SLIDER
    @IBAction func markchanged(_ sender: UISlider) {

        let marks = Int(sender.value)
        markslabel.text = "Marks: \(marks)"
    }

    // ADD STUDENT
    @IBAction func addstudent(_ sender: Any) {

        let s = NSEntityDescription.insertNewObject(
            forEntityName: "Student",
            into: context
        ) as! Student

        s.name = txtname.text
        s.enrollment = txten.text
        s.email = txtemail.text

        s.course = segcourse.titleForSegment(
            at: segcourse.selectedSegmentIndex
        )

        s.marks = Int32(markslider.value)
        s.status = switchstatus.isOn

        do {
            try context.save()
            fetchstudent()

            txtname.text = ""
            txten.text = ""
            txtemail.text = ""

            markslider.value = 0
            markslabel.text = "Marks: 0"

        } catch {
            print(error)
        }
    }

    // FETCH STUDENT
    func fetchstudent() {

        let request = NSFetchRequest<Student>(entityName: "Student")

        do {
            student = try context.fetch(request)
            collectionview.reloadData()

        } catch {
            print(error)
        }
    }

    // NUMBER OF CELLS
    func collectionView(_ collectionView: UICollectionView,
                        numberOfItemsInSection section: Int) -> Int {

        return student.count
    }

    // DISPLAY STUDENT
    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {

        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: "cell",
            for: indexPath
        )

        let s = student[indexPath.row]

        cell.contentView.subviews.forEach {
            $0.removeFromSuperview()
        }

        let label = UILabel(frame: CGRect(x: 5, y: 5, width: 180, height: 120))

        label.numberOfLines = 0

        label.text = "Name: \(s.name ?? "")\nEnrollment: \(s.enrollment ?? "")\nEmail: \(s.email ?? "")\nCourse: \(s.course ?? "")\nMarks: \(s.marks)\nStatus: \(s.status ? "Active" : "Inactive")"

        cell.contentView.addSubview(label)

        return cell
    }
}
