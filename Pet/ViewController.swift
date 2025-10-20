import UIKit

// Celda personalizada
class TestCell: UITableViewCell {
    @IBOutlet weak var thumbnailImage: UIImageView!
    @IBOutlet weak var tituloLabel: UILabel!
    @IBOutlet weak var SubtituloLabel: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        thumbnailImage.contentMode = .scaleAspectFill
        thumbnailImage.clipsToBounds = true
    }
}

// Controlador principal
class ViewController: UITableViewController {

    let especies = ["Caninos", "Felinos", "Roedores", "Aves", "Marinos"]

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 120
    }

    // MARK: - UITableViewDataSource
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        especies.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "testCell", for: indexPath) as? TestCell else {
            return UITableViewCell()
        }
        let especie = especies[indexPath.row]
        cell.tituloLabel.text = especie
        cell.SubtituloLabel.text = "Toca para ver razas de \(especie.lowercased())"
        cell.thumbnailImage.image = UIImage(named: "\(indexPath.row)")
        return cell
    }

    // MARK: - UITableViewDelegate
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        performSegue(withIdentifier: "mostrarRazasSegue", sender: indexPath)
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard segue.identifier == "mostrarRazasSegue",
              let destino = segue.destination as? RazasViewController else { return }
        let idx = (sender as? IndexPath) ?? tableView.indexPathForSelectedRow
        guard let indexPath = idx else { return }
        destino.especie = especies[indexPath.row]
    }
}
