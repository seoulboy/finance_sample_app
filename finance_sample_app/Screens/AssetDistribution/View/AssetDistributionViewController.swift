//
//  MainViewController.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/3/25.
//

import UIKit
import SnapKit

final class AssetDistributionViewController: UIViewController {
    
    private lazy var circularChartWrapperView = DoughnutChartWrapperView(title: viewModel.config.title,
                                                                         subTitle: viewModel.config.subTitle)
    
    private var viewModel: AssetDistributionViewModelInterface
    
    private let stackView = UIStackView()
    
    init(viewModel: AssetDistributionViewModelInterface) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
        bindOutputs()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViews()
        addTapGestureToChartWrapperView()
        viewModel.onViewDidLoad()
    }
    
    private func bindOutputs() {
        viewModel.onAssetListLoad = { [weak self] assets in
            self?.setupCircularChartWrapperView(assets: assets)
            self?.setupAssetBarChartWrapperView(assets: assets)
        }
    }
    
    private func setupCircularChartWrapperView(assets: [AssetViewModel]) {
        circularChartWrapperView.setChartRatios(assets.map(\.ratio), colors: assets.map(\.color))
    }
    
    private func setupAssetBarChartWrapperView(assets: [AssetViewModel]) {
        assets.forEach { asset in
            let view = AssetBarChartWrapperView(title: asset.title, ratio: asset.ratio, color: asset.color)
            stackView.addArrangedSubview(view)
        }
        stackView.addArrangedSubview(UIView())
    }
    
    private func addTapGestureToChartWrapperView() {
        let tapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(tappedChartWrapperView))
        circularChartWrapperView.addGestureRecognizer(tapGestureRecognizer)
    }
    
    @objc func tappedChartWrapperView() {
        viewModel.tappedChartWrapperView()
    }
    
    private func setupViews() {
        title = viewModel.config.pageTitle
        navigationController?.navigationBar.titleTextAttributes = [.foregroundColor: UIColor.white]
        view.backgroundColor = UIColor(rgb: 0x2A313A)
        
        view.addSubview(circularChartWrapperView)
        circularChartWrapperView.snp.makeConstraints {  make in
            make.horizontalEdges.equalToSuperview()
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top)
            make.height.equalTo(200)
        }
        
        stackView.axis = .vertical
        stackView.spacing = 40
        view.addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.horizontalEdges.equalToSuperview().inset(25)
            make.top.equalTo(self.circularChartWrapperView.snp.bottom).offset(20)
            make.bottom.equalTo(self.view.safeAreaLayoutGuide.snp.bottom)
        }
    }
}
