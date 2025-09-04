//
//  MainViewModel.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/3/25.
//

import Foundation

protocol MainViewModelNavigationDelegate: AnyObject {
    func moveToAssetDetail()
}

protocol MainViewModelInterface {
    var config: MainViewConfig { get }
    
    var onAssetLoad: (([AssetViewModel]) -> Void)? { get set }
    
    func onViewDidLoad()
    func tappedChartWrapperView()
}

final class MainViewModel: MainViewModelInterface {
    
    // MARK: Output
    
    var onAssetLoad: (([AssetViewModel]) -> Void)?

    // MARK: Input

    func onViewDidLoad()  {
        guard let responseData = loadData() else { return }
        let assetViewModels = convertToViewModel(responseData)
        let combinedAssetViewModels = combineByAssetType(assetViewModels)
        onAssetLoad?(combinedAssetViewModels)
    }
    
    func tappedChartWrapperView() {
        navigationDelegate?.moveToAssetDetail()
    }
    
    // MARK: Properties
    
    weak var navigationDelegate: MainViewModelNavigationDelegate?
    let config = MainViewConfig()
    
    
    // MARK: Constructor

    init(navigationDelegate: MainViewModelNavigationDelegate) {
        self.navigationDelegate = navigationDelegate
    }
    
    // MARK: Methods
    
    private func loadData() -> AssetResponse? {
        guard let path = Bundle.main.path(forResource: "MainMockData", ofType: "json") else {
            print("MainMockData.json not found")
            return nil
        }
        
        guard let data = try? Data(contentsOf: URL(filePath: path)),
                let assetResponse = try? JSONDecoder().decode(AssetResponse.self, from: data) else {
            return nil
        }
        return assetResponse
    }
    
    private func convertToViewModel(_ response: AssetResponse) -> [AssetViewModel] {
        let mapper = AssetPropertyMapper()
        let assetViewModels = response.data.assetList.compactMap { (asset: AssetList) -> AssetViewModel? in
            guard let type = AssetType(rawValue: asset.type) else { return nil }
            return AssetViewModel(type: type,
                                  title: mapper.getTitle(for: type),
                                  ratio: asset.ratio,
                                  color: mapper.getColor(for: type))
        }
        return assetViewModels
    }
    
    private func combineByAssetType(_ viewModels: [AssetViewModel]) -> [AssetViewModel] {
        let mapper = AssetPropertyMapper()
        return AssetType.allCases.map { type in
            let filtered = viewModels.filter { $0.type == type }
            
            var result = AssetViewModel(type: type,
                                        title: mapper.getTitle(for: type),
                                        ratio: 0,
                                        color: mapper.getColor(for: type))
            
            filtered.forEach { result = result.addRatio($0) }
            return result
        }
    }
}
