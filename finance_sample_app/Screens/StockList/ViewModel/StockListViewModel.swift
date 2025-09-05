//
//  StockListViewModel.swift
//  finance_sample_app
//
//  Created by Imho Jang on 9/4/25.
//

import Foundation

protocol StockListNavigationDelegate: AnyObject {
    func tappedBackButton()
}

protocol StockListViewModelInterface {
    var config: StockListViewConfig { get }
    
    var onStockListLoad: (([StockItemViewModel]) -> Void)? { get set }
    
    func onViewDidLoad()
    func tappedBackButton()
}

final class StockListViewModel: StockListViewModelInterface {
    
    // MARK: Output
    
    var onStockListLoad: (([StockItemViewModel]) -> Void)?
    
    // MARK: Input

    func onViewDidLoad()  {
        guard let responseData = loadData(),
              let viewModels = convertDtoToViewModel(responseData) else { return }
        onStockListLoad?(viewModels)
    }
    
    func tappedBackButton() { navigationDelegate?.tappedBackButton() }
    
    // MARK: Properties
    
    weak var navigationDelegate: StockListNavigationDelegate?
    let config = StockListViewConfig()
    
    
    // MARK: Constructor

    init(navigationDelegate: StockListNavigationDelegate) {
        self.navigationDelegate = navigationDelegate
    }
    
    // MARK: Methods
    
    private func loadData() -> StockListResponse? {
        guard let path = Bundle.main.path(forResource: "StockListMockData", ofType: "json") else {
            print("StockListMockData.json not found")
            return nil
        }
        
        guard let data = try? Data(contentsOf: URL(filePath: path)),
              let response = try? JSONDecoder().decode(StockListResponse.self, from: data) else {
            print("StockListMockData.json decode failed")
            return nil
        }
        return response
    }
    
    private func convertDtoToViewModel(_ response: StockListResponse) -> [StockItemViewModel]? {
        return response.stockList?.compactMap(convertStockItemToViewModel(_:))
    }
    
    private func convertStockItemToViewModel(_ item: StockItem) -> StockItemViewModel? {
        guard let title = item.title,
              let quantity = item.quantity,
              let rateOfReturn = item.rateOfReturn else { return nil }
        
        return StockItemViewModel(logoImageString: config.logoImageName,
                                  title: title,
                                  description: item.description,
                                  quantity: quantity,
                                  rateOfReturn: rateOfReturn,
                                  todaysRateOfReturn: config.todaysRateOfReturn)
    }
}
