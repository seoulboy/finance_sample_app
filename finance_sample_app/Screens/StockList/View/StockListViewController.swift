//
//  StockListViewController.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/4/25.
//

import UIKit
import SnapKit

final class StockListViewController: UIViewController, BackNavigationConfigurable {
    
    private var viewModel: StockListViewModelInterface
    private lazy var collectionView = createCollectionView()
    private lazy var dataSource = createDataSource()
    private let coloredBackgroundView = UIView()
    private var topFade = UIView()
    private var topGradient = CAGradientLayer()
    
    init(viewModel: StockListViewModelInterface) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
        bindOutputs()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        topGradient.frame = topFade.bounds
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setBackButton()
        setupViews()
        viewModel.onViewDidLoad()
    }
    
    private func bindOutputs() {
        viewModel.onStockListLoad = { [weak self] stockList in
            self?.applySnapshot(stockList)
        }
    }
    
    func tappedBackButton() {
        viewModel.tappedBackButton()
    }
    
    private func setupViews() {
        view.backgroundColor = .white
        navigationItem.leftBarButtonItem?.tintColor = .white
        
        view.addSubview(coloredBackgroundView)
        coloredBackgroundView.backgroundColor = UIColor(rgb: 0x4AC9CF)
        coloredBackgroundView.snp.makeConstraints { make in
            make.top.equalToSuperview()
            make.horizontalEdges.equalToSuperview()
            make.height.equalTo(250)
        }
        view.addSubview(collectionView)
        collectionView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top)
            make.leading.trailing.bottom.equalToSuperview()
        }
        addFadeOverlays(to: collectionView)
    }
    
    func addFadeOverlays(to collectionView: UICollectionView) {
        topGradient.colors = [
            UIColor.black.withAlphaComponent(0.2).cgColor,
            UIColor.black.withAlphaComponent(0).cgColor
        ]
        topGradient.startPoint = CGPoint(x: 0.5, y: 0.0)
        topGradient.endPoint = CGPoint(x: 0.5, y: 1.0)
        topFade.layer.addSublayer(topGradient)
        
        view.addSubview(topFade)
        
        topFade.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top)
            make.leading.trailing.equalToSuperview()
            make.height.equalTo(5)
        }
    }
    
    private func createCollectionView() -> UICollectionView {
        let view = UICollectionView(frame: .zero, collectionViewLayout: createLayout())
        view.backgroundColor = .clear
        view.register(StockItemCell.self , forCellWithReuseIdentifier: StockItemCell.reuseIdentifier)
        view.register(StockListHeaderView.self,
                      forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader,
                      withReuseIdentifier: StockListHeaderView.reuseIdentifier)
        view.showsVerticalScrollIndicator = false
        view.showsHorizontalScrollIndicator = false
        view.delegate = self
        return view
    }
    
    // MARK: - CollectionViewLayout
    
    private func createLayout() -> UICollectionViewLayout {
        let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0), heightDimension: .absolute(150))
        let item = NSCollectionLayoutItem(layoutSize: itemSize)
        let groupSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0), heightDimension: .absolute(150))
        let group = NSCollectionLayoutGroup.vertical(layoutSize: groupSize, subitems: [item])
        group.contentInsets = .init(top: 0, leading: 10, bottom: 0, trailing: 10)
        let section = NSCollectionLayoutSection(group: group)
        section.interGroupSpacing = 10
        let headerSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0), heightDimension: .estimated(150))
        let header = NSCollectionLayoutBoundarySupplementaryItem(layoutSize: headerSize,
                                                                 elementKind: UICollectionView.elementKindSectionHeader,
                                                                 alignment: .top)
        section.boundarySupplementaryItems = [header]
        let layout = UICollectionViewCompositionalLayout(section: section)
        return layout
    }
    
    // MARK: - CollectionViewDataSource
    
    enum Section: Int { case main }
    
    typealias DataSource = UICollectionViewDiffableDataSource<Section, StockItemViewModel>
    
    private func createDataSource() -> DataSource {
        let dataSource = DataSource(collectionView: collectionView) { collectionView, indexPath, itemIdentifier in
            guard let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: StockItemCell.reuseIdentifier,
                for: indexPath
            ) as? StockItemCell else { return UICollectionViewCell() }
            cell.configure(with: itemIdentifier)
            return cell
        }
        dataSource.supplementaryViewProvider = { [weak self] collectionView, kind, indexPath in
            guard let self,
                  kind == UICollectionView.elementKindSectionHeader,
                  let header = collectionView.dequeueReusableSupplementaryView(ofKind: kind,
                                                                               withReuseIdentifier: StockListHeaderView.reuseIdentifier,
                                                                               for: indexPath) as? StockListHeaderView
            else { return nil }
            header.configure(title: viewModel.config.title, subtitle: viewModel.config.subtitle)
            return header
        }
        return dataSource
    }
    
    typealias Snapshot = NSDiffableDataSourceSnapshot<Section, StockItemViewModel>
    
    private func applySnapshot(_ models: [StockItemViewModel]) {
        var snapshot = Snapshot()
        snapshot.appendSections([.main])
        snapshot.appendItems(models)
        dataSource.apply(snapshot, animatingDifferences: false)
    }
    
}

extension StockListViewController: UICollectionViewDelegate {
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        if scrollView.contentOffset.y > 10 {
            guard topFade.alpha != 1 else { return }
            let animation = UIViewPropertyAnimator(duration: 0.2,
                                                   curve: .easeInOut,
                                                   animations: { self.topFade.alpha = 1 })
            animation.startAnimation()
        } else {
            guard topFade.alpha != 0 else { return }
            let animation = UIViewPropertyAnimator(duration: 0.2,
                                                   curve: .easeInOut,
                                                   animations: { self.topFade.alpha = 0 })
            animation.startAnimation()
        }
    }
}
