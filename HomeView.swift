
import UIKit
import CoreData

class HomeViewController: UIViewController, UICollectionViewDataSource, UICollectionViewDelegate, UISearchBarDelegate {

    @IBOutlet weak var txtName: UITextField!
    @IBOutlet weak var txtEnrollment: UITextField!
    @IBOutlet weak var txtEmail: UITextField!
    @IBOutlet weak var segCourse: UISegmentedControl!
    @IBOutlet weak var sliderMarks: UISlider!
    @IBOutlet weak var lblMarks: UILabel!
    @IBOutlet weak var switchStatus: UISwitch!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var searchBar: UISearchBar!

    var students: [Student] = []
    var filteredStudents: [Student] = []
    var context: NSManagedObjectContext!

    override func viewDidLoad() {
        super.viewDidLoad()

        context = (UIApplication.shared.delegate as! AppDelegate)
            .persistentContainer.viewContext

        collectionView.dataSource = self
        collectionView.delegate = self
        searchBar.delegate = self

        fetchStudents()
    }

    // MARKS SLIDER
    @IBAction func marksChanged(_ sender: UISlider) {
        let marks = Int(sender.value)
        lblMarks.text = "Marks: \(marks)"
    }

    // SAVE STUDENT
    @IBAction func addStudent(_ sender: UIButton) {

        let student = NSEntityDescription.insertNewObject(
            forEntityName: "Student",
            into: context
        ) as! Student

        student.name = txtName.text
        student.enrollment = txtEnrollment.text
        student.email = txtEmail.text

        student.course = segCourse.titleForSegment(
            at: segCourse.selectedSegmentIndex
        )

        student.marks = Int32(sliderMarks.value)
        student.status = switchStatus.isOn

        do {
            try context.save()

            fetchStudents()

            txtName.text = ""
            txtEnrollment.text = ""
            txtEmail.text = ""

            sliderMarks.value = 0
            lblMarks.text = "Marks: 0"

            print("Student Saved Successfully")

        } catch {
            print("Save Error: \(error)")
        }
    }

    // FETCH STUDENTS
    func fetchStudents() {

        let request = NSFetchRequest<Student>(
            entityName: "Student"
        )

        do {
            students = try context.fetch(request)
            filteredStudents = students
            collectionView.reloadData()

        } catch {
            print("Fetch Error: \(error)")
        }
    }

    // COLLECTION VIEW
    func collectionView(_ collectionView: UICollectionView,
                        numberOfItemsInSection section: Int) -> Int {
        return filteredStudents.count
    }

    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {

        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: "cell",
            for: indexPath
        )

        let student = filteredStudents[indexPath.row]

        cell.contentView.backgroundColor = UIColor.lightGray
        cell.contentView.layer.cornerRadius = 8

        let label = UILabel(frame: CGRect(x: 10, y: 10, width: 180, height: 100))
        label.numberOfLines = 0

        label.text = """
        Name: \(student.name ?? "")
        Enrollment: \(student.enrollment ?? "")
        Course: \(student.course ?? "")
        Marks: \(student.marks)
        """

        cell.contentView.subviews.forEach { $0.removeFromSuperview() }
        cell.contentView.addSubview(label)

        return cell
    }

    // SEARCH STUDENT
    func searchBar(_ searchBar: UISearchBar,
                   textDidChange searchText: String) {

        if searchText.isEmpty {
            filteredStudents = students
        } else {
            filteredStudents = students.filter {
                ($0.name ?? "").lowercased().contains(
                    searchText.lowercased()
                )
            }
        }

        collectionView.reloadData()
    }

    // DELETE STUDENT
    func collectionView(_ collectionView: UICollectionView,
                        commit editingStyle: UITableViewCell.EditingStyle,
                        forItemAt indexPath: IndexPath) {

        if editingStyle == .delete {
            context.delete(filteredStudents[indexPath.row])

            do {
                try context.save()
                fetchStudents()
            } catch {
                print("Delete Error: \(error)")
            }
        }
    }
}
