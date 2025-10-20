import UIKit

class RazasViewController: UITableViewController {

    var especie: String?   // Recibe la especie
    @IBOutlet weak var tituloLabel: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()
        updateUI()
    }

    private func updateUI() {
        guard isViewLoaded else { return }
        tituloLabel.text = especie.map { "Razas de \($0)" } ?? "Sin especie seleccionada"
    }
}
