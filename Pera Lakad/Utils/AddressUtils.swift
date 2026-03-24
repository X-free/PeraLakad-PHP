//
//  AddressUtils.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/25.
//

class AddressListModel: BaseModel {
    var palms: [AddressItem]?
}

class AddressUtils {
    static let shared = AddressUtils()
    
    var addressList: [AddressItem] = []
    
    private init() {
        getData(showLoad: false)
    }
    
    func getData(showLoad: Bool, complete: ((Bool) -> ())? = nil) {
        NetworkManager.shared.get(path: "/ppl/harder", showLoading: showLoad, showError: showLoad) { (result: ZBHttpResult<AddressListModel>?, error: Error?) in
            if let result = result, result.yu == "0" {
                self.addressList = result.concerned?.palms ?? []
                complete?(true)
            } else {
                complete?(false)
            }
        }
    }
}
