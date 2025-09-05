//
//  AssetDistributionViewModel.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/3/25.
//

import Foundation

protocol AssetDistributionNavigationDelegate: AnyObject {
    func tappedChartWrapperView()
}

protocol AssetDistributionViewModelInterface {
    var config: MainViewConfig { get }
    
    var onAssetListLoad: (([AssetViewModel]) -> Void)? { get set }
    
    func onViewDidLoad()
    func tappedChartWrapperView()
}

final class AssetDistributionViewModel: AssetDistributionViewModelInterface {
    
    // MARK: Output
    
    var onAssetListLoad: (([AssetViewModel]) -> Void)?

    // MARK: Input

    func onViewDidLoad()  {
        guard let responseData = loadData(),
              let assetViewModels = convertDtoToViewModel(responseData) else { return }
        
        let combinedAssetViewModelsByType = combineByAssetType(assetViewModels)
        onAssetListLoad?(combinedAssetViewModelsByType)
    }
    
    func tappedChartWrapperView() { navigationDelegate?.tappedChartWrapperView() }
    
    // MARK: Properties
    
    weak var navigationDelegate: AssetDistributionNavigationDelegate?
    let config = MainViewConfig()
    
    
    // MARK: Constructor

    init(navigationDelegate: AssetDistributionNavigationDelegate) {
        self.navigationDelegate = navigationDelegate
    }
    
    // MARK: Methods
    
    private func loadData() -> AssetResponse? {
        guard let path = Bundle.main.path(forResource: "AssetDistributionMockData", ofType: "json") else {
            print("AssetDistributionMockData.json not found")
            return nil
        }
        
        guard let data = try? Data(contentsOf: URL(filePath: path)),
              let response = try? JSONDecoder().decode(AssetResponse.self, from: data) else {
            return nil
        }
        return response
    }
    
    private func convertDtoToViewModel(_ response: AssetResponse) -> [AssetViewModel]? {
        return response.data?.assetList?.compactMap(convertAssetItemToViewModel(_:))
    }
    
    private func convertAssetItemToViewModel(_ item: AssetItem) -> AssetViewModel? {
        guard let type = AssetType(rawValue: item.type ?? "") else { return nil }
        let mapper = AssetPropertyMapper()
        return AssetViewModel(type: type,
                              title: mapper.getTitle(for: type),
                              ratio: item.ratio ?? 0,
                              color: mapper.getColor(for: type))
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
