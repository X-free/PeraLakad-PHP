import Alamofire
import UIKit
import Security
import DeviceKit
import AdSupport

/// 接口地址
var baseUrl: String = "https://pt-limjoco-construction.com/peralakadapi"

/// h5
var h5Url: String = "https://pt-limjoco-construction.com"

/// 隐私协议
var privacyUrl: String = h5Url + "/ugliJellyfi"

var onlineService: String = h5Url + "/halibutPapa"

// 请求内容类型枚举
enum ContentType {
    case formUrlEncoded  // application/x-www-form-urlencoded
    case multipartFormData  // multipart/form-data
    case json  // application/json
    
    // 获取对应的Content-Type头部值
    var value: String {
        switch self {
        case .formUrlEncoded:
            return "application/x-www-form-urlencoded"
        case .multipartFormData:
            return "multipart/form-data"
        case .json:
            return "application/json"
        }
    }
    
    // 获取对应的参数编码器
    var parameterEncoder: ParameterEncoder {
        switch self {
        case .formUrlEncoded:
            return URLEncodedFormParameterEncoder.default
        case .multipartFormData:
            return JSONParameterEncoder.default  // 实际multipart会特殊处理
        case .json:
            return JSONParameterEncoder.default
        }
    }
}

// 支持DeBaseModel的网络响应模型
struct ZBHttpResult<T: BaseModel> {
    /// 0 请求成功  -2 登录失效 其他- 失败
    let yu: String
    /// 返回的提示信息
    let lan: String
    /// 返回的数据
    let concerned: T?
}

let kIdfa = "kIdfa"

// 公共参数拦截器
final class CommonParamsInterceptor: RequestInterceptor, Sendable {
    static let shared = CommonParamsInterceptor()
    private init() {}
    
    private var sessionId: String?
    
    func updateSessionId(_ id: String?) {
        sessionId = id
    }
    
    var idfa: String {
        ASIdentifierManager.shared().advertisingIdentifier.uuidString
    }
    
    var deviceInfo: (name: String, systemVersion: String, idfv: String) {
        let device = UIDevice.current
        let keychain = KeychainManager.shared
        let idfvKey = "app_device_idfv"
        // 尝试从钥匙串获取IDFV
        if let storedIDFV = keychain.getValue(forKey: idfvKey) {
            return (
                name: DeviceKit.Device.current.safeDescription,
                systemVersion: device.systemVersion,
                idfv: storedIDFV
            )
        }
        
        // 如果钥匙串中没有，获取设备IDFV并存储
        let deviceIDFV = device.identifierForVendor?.uuidString ?? UUID().uuidString
        // 存入钥匙串
        _ = keychain.set(value: deviceIDFV, forKey: idfvKey)
        
        return (
            name: device.name,
            systemVersion: device.systemVersion,
            idfv: deviceIDFV
        )
    }
    
    var commonParams: [String: String] {
        let info = deviceInfo
        return [
            "tactless": "ios",
            "despite": appVersion,
            "seem": info.name,
            "task": info.idfv,
            "automatic": info.systemVersion,
            "leaders": "peralakadapi",
            "victims": sessionId ?? "",
            "comfort": info.idfv,
            "boyfine": confusionString
        ]
    }
    
    func adapt(_ urlRequest: URLRequest, for session: Session, completion: @escaping (Result<URLRequest, Error>) -> Void) {
        var request = urlRequest
        
        guard let url = request.url else {
            completion(.failure(NetworkError.invalidURL))
            return
        }
        
        if var urlComponents = URLComponents(url: url, resolvingAgainstBaseURL: false) {
            var queryItems = urlComponents.queryItems ?? []
            
            // 添加公共参数到URL查询
            commonParams.forEach { key, value in
                if !queryItems.contains(where: { $0.name == key }) {
                    queryItems.append(URLQueryItem(name: key, value: value))
                }
            }
            
            urlComponents.queryItems = queryItems
            request.url = urlComponents.url
            
            print(urlComponents.url ?? "")
        }
        
        completion(.success(request))
    }
}

// 网络错误枚举
enum NetworkError: Error {
    case invalidURL
    case invalidBaseURL
    case invalidParameters
}

// 网络工具类
final class NetworkManager {
    static let shared = NetworkManager()
    private init() {}
    
    private let session: Session = {
        let configuration = URLSessionConfiguration.af.default
        return Session(
            configuration: configuration,
            interceptor: CommonParamsInterceptor.shared
        )
    }()
    
    // 拼接完整URL
    private func fullUrl(for path: String) -> URL? {
        // 如果是完整URL，直接使用
        if let url = URL(string: path), url.scheme != nil {
            return url
        }
        
        return URL(string: encoding(url: baseUrl + path))
    }
    
    // MARK: - GET请求
    func get<T: BaseModel>(
        path: String,  // 可以是相对路径或完整URL
        parameters: [String: String]? = nil,
        showLoading: Bool = true,
        showError: Bool = true,
        completion: @escaping (ZBHttpResult<T>?, Error?) -> Void
    ) {
        guard var url = fullUrl(for: path) else {
            completion(nil, NetworkError.invalidURL)
            return
        }
        if var urlComponents = URLComponents(url: url, resolvingAgainstBaseURL: false) {
            var queryItems = urlComponents.queryItems ?? []
            
            // 添加公共参数到URL查询
            parameters?.forEach { key, value in
                if !queryItems.contains(where: { $0.name == key }) {
                    queryItems.append(URLQueryItem(name: key, value: "\(value)"))
                }
            }
            
            urlComponents.queryItems = queryItems
            url = urlComponents.url ?? url
        }
        print(url)
        if showLoading {
            ProgressHUD.shared.showLoading()
        }
        session.request(
            url,
            method: .get,
            parameters: parameters,
            encoder: URLEncodedFormParameterEncoder.default
        )
        .validate(statusCode: 200..<300)
        .response {[weak self] response in
            self?.handleResponse(response: response, showLoading: showLoading, showError: showError, completion: completion)
        }
    }
    
    // MARK: - POST请求
    func post<T: BaseModel>(
        path: String,  // 可以是相对路径或完整URL
        parameters: [String: String]? = nil,
        data: Data? = nil,
        showLoading: Bool = true,
        showError: Bool = true,
        contentType: ContentType = .formUrlEncoded,  // 默认第一种类型
        completion: @escaping (ZBHttpResult<T>?, Error?) -> Void
    ) {
        guard let url = fullUrl(for: path) else {
            completion(nil, NetworkError.invalidURL)
            return
        }
        
        if showLoading {
            ProgressHUD.shared.showLoading()
        }
        
        print(url)
        print(parameters as Any)
        
        // 普通表单或JSON请求
        if contentType != .multipartFormData {
            var headers: HTTPHeaders = []
            headers.add(name: "Content-Type", value: contentType.value)
            
            session.request(
                url,
                method: .post,
                parameters: parameters,
                encoder: contentType.parameterEncoder,
                headers: headers
            )
            .validate(statusCode: 200..<300)
            .response {[weak self] response in
                self?.handleResponse(response: response, showLoading: showLoading, showError: showError, completion: completion)
            }
        }
        //  multipart/form-data请求（文件上传等）
        else {
            session.upload(multipartFormData: { multipartFormData in
                if let dict = parameters {
                    for (key, value) in dict {
                        multipartFormData.append(value.data(using: .utf8)!, withName: key)
                    }
                }
                if let data = data {
                    multipartFormData.append(data, withName: "proven", fileName: "\(confusionString).jpg", mimeType: "image/jpeg")
                }
            }, to: url)
            .validate(statusCode: 200..<300)
            .response {[weak self] response in
                self?.handleResponse(response: response, showLoading: showLoading, showError: showError, completion: completion)
            }
        }
    }
    
    // 上传文件专用方法（multipart/form-data）
    func upload<T: BaseModel>(
        path: String,
        parameters: [String: Any]? = nil,
        showLoading: Bool = true,
        showError: Bool = true,
        files: [(data: Data, name: String, fileName: String, mimeType: String)],
        completion: @escaping (ZBHttpResult<T>?, Error?) -> Void
    ) {
        guard let url = fullUrl(for: path) else {
            completion(nil, NetworkError.invalidURL)
            return
        }
        
        if showLoading {
            ProgressHUD.shared.hide()
        }
        
        session.upload(multipartFormData: { multipartFormData in
            // 添加普通参数
            if let dict = parameters {
                
                for (key, value) in dict {
                    if let stringValue = value as? String {
                        multipartFormData.append(stringValue.data(using: .utf8)!, withName: key)
                    } else {
                        let stringValue = String(describing: value)
                        multipartFormData.append(stringValue.data(using: .utf8)!, withName: key)
                    }
                }
            }
            
            // 添加文件
            for file in files {
                multipartFormData.append(
                    file.data,
                    withName: file.name,
                    fileName: file.fileName,
                    mimeType: file.mimeType
                )
            }
        }, to: url)
        .validate(statusCode: 200..<300)
        .response {[weak self] response in
            self?.handleResponse(response: response, showLoading: showLoading, showError: showError, completion: completion)
        }
    }
    
    func handleResponse<T: BaseModel>(
        response: AFDataResponse<Data?>,
        showLoading: Bool,
        showError: Bool,
        completion: @escaping (ZBHttpResult<T>?, Error?) -> Void
    ) {
        if showLoading {
            ProgressHUD.shared.hide()
        }
        // 处理响应结果
        switch response.result {
        case .success(let data):
            guard let data = data else {
                print("请求成功但无数据")
                completion(nil, NSError(domain: "Request failed", code: 900))
                return
            }
            do {
                let json = try JSONSerialization.jsonObject(with: data, options: .mutableContainers)
                if let json = json as? Dictionary<String, Any> {
                    let result = ZBHttpResult(yu: json["yu"] as? String ?? "0", lan: json["lan"] as? String ?? "", concerned: (T.self).deserialize(from: json["concerned"] as? [String: Any]))
                    print(json)
                    // 根据状态码进行不同处理
                    switch result.yu {
                    case "0":
                        // 请求成功，解析数据
                        completion(result, nil)
                    case "-2":
                        // 登录失效
                        print("登录已失效，请重新登录")
                        if showError {
                            ProgressHUD.shared.showToast(result.lan)
                        }
                        completion(nil, NSError(domain: "Request failed", code: 1000))
                        UserManager.shared.clearUserInfo()
                        ProgressHUD.shared.showToast(result.lan)
                        let app: AppDelegate = UIApplication.shared.delegate as! AppDelegate
                        app.window?.rootViewController = LoginViewController()
                        app.window?.makeKeyAndVisible()
                    default:
                        // 其他错误
                        if showError {
                            ProgressHUD.shared.showToast(result.lan)
                        }
                        completion(nil, NSError(domain: "Request failed", code: 1200))
                    }
                } else {
                    completion(nil, NSError(domain: "Request failed", code: 1200))
                }
            } catch {
                print("数据解析失败: \(error.localizedDescription)")
                // 可以打印原始数据用于调试
                if let jsonString = String(data: data, encoding: .utf8) {
                    print("原始数据: \(jsonString)")
                }
                if showError {
                    ProgressHUD.shared.showToast("Request failed")
                }
                completion(nil, error)
            }
            
        case .failure(let error):
            print("请求失败: \(error.localizedDescription)")
            // 处理网络错误
            if let underlyingError = error.underlyingError {
                print("底层错误: \(underlyingError)")
            }
            if showError {
                ProgressHUD.shared.showToast("Request failed")
            }
            completion(nil, error)
        }
    }
    
    func dictionaryToData(_ json: Any) -> Data? {
        do {
            // 利用 JSONSerialization 将字典转为 Data
            let data = try JSONSerialization.data(withJSONObject: json, options: [])
            return data
        } catch {
            print("字典转 Data 失败：\(error.localizedDescription)")
            return nil
        }
    }
    
    // 更新会话ID
    func updateSessionId(_ id: String?) {
        CommonParamsInterceptor.shared.updateSessionId(id)
    }
}
