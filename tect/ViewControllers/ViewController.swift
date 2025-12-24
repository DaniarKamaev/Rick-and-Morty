//
//  ViewController.swift
//  tect
//
//  Created by а on 23.12.2025.
//
import UIKit

final class ViewController: UIViewController {
    
    private let network = Network()
    private var cards: UICollectionView!
    private let refresh = UIRefreshControl()
    
    private var characters: [Character] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        getRequest()
    }
    
    private func setupUI() {
        view.backgroundColor = .systemBackground
        setupCollectionView()
        setupNavigationBar()
        setupRefresh()
    }
    
    private func setupNavigationBar() {
        title = "Rick and Morty"
        navigationController?.navigationBar.prefersLargeTitles = true
    }
    
    private func setupCollectionView() {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = 10
        layout.minimumInteritemSpacing = 10
        layout.sectionInset = UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10)
        
        cards = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cards.translatesAutoresizingMaskIntoConstraints = false
        cards.delegate = self
        cards.dataSource = self
        cards.register(CharacterCell.self, forCellWithReuseIdentifier: "CharacterCell")
        cards.backgroundColor = .systemBackground
        cards.showsVerticalScrollIndicator = false
        
        view.addSubview(cards)
        
        NSLayoutConstraint.activate([
            cards.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            cards.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            cards.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            cards.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    private func setupRefresh()
    {
        cards.refreshControl = UIRefreshControl()
        cards.refreshControl?.addTarget(self, action:
                                           #selector(handleRefreshControl),
                                           for: .valueChanged)
    }
    
    
    
    private func getRequest() {
        network.getData { [weak self] result in
            switch result {
            case .success(let data):
                do {
                    let response = try JSONDecoder().decode(CharacterResponse.self, from: data)
                    self?.characters = response.results
                    
                    DispatchQueue.main.async {
                        self?.cards.reloadData()
                    }
                    
                } catch {
                    print("Decoding error: \(error.localizedDescription)")
                }
                
            case .failure(let error):
                print("Network error: \(error.localizedDescription)")
            }
        }
    }
    
    @objc func handleRefreshControl() {
        print("UPDATE")
       DispatchQueue.main.async {
          self.cards.reloadData()
          self.cards.refreshControl?.endRefreshing()
       }
    }
}

// MARK: - UICollectionView DataSource & Delegate
extension ViewController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return characters.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CharacterCell", for: indexPath) as! CharacterCell
        let character = characters[indexPath.row]
        cell.configure(with: character)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let padding: CGFloat = 10
        let collectionViewWidth = collectionView.frame.width
        let itemWidth = (collectionViewWidth - padding * 3) / 2
        return CGSize(width: itemWidth, height: itemWidth + 40)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let character = characters[indexPath.row]
        let detailVC = CharacterDetailViewController(character: character)
        navigationController?.pushViewController(detailVC, animated: true)
    }
}
