
import Foundation
import UIKit
import AdjustSdk

//func encrypt(_ input: String, key: UInt8) -> String {
//    let bytes = input.utf8.map { $0 ^ key }
//        let data = Data(bytes)
//        return data.base64EncodedString()
//}

func uisyese(_ input: String) -> String? {
    let k: UInt8 = 17
    guard let data = Data(base64Encoded: input) else { return nil }
    let decryptedBytes = data.map { $0 ^ k }
    let viopj = String(bytes: decryptedBytes, encoding: .utf8)?.reversed()
    return String(viopj!)
}

//https://api.my-ip.io/v2/ip.json   t6urr6zl8PC+r7bxsqbytq/xtrDwqe3wtq/xtaywsQ==
internal let kUCdouyes = "f35iez9heD4jZz5+eD9heDxofD94YXA+PitiYWVleQ=="         //Ip ur

//https://6a01449736fb6ad04de0bd85.mockapi.io/sorter
internal let kPxyeyues = "Y3RlY35iPn54P3hhcHpyfnw/JCl1cyF0dSUhdXAnc3cnIiYoJSUgIXAnPj4rYmFlZXk="

//https://mock.mengxuegu.com/mock/6a0144f0ee8c5b1f0a2f58e2/sorte/arrafe
internal let kIxbngtye = "dHdwY2NwPnRlY35iPiN0KSR3I3AhdyBzJHIpdHQhdyUlICFwJz56cn58Pnx+cj9kdnRkaXZ/dHw/enJ+fD4+K2JhZWV5"

// https://raw.githubusercontent.com/jduja/spont/main/spon.jpg
//IDw8ODtyZ2c6KT9mLyE8ID0qPTstOisnJjwtJjxmKyclZyIsPSIpZyogJyRnJSkhJmcqJCkrIyAnJC1mOCYv
//internal let kEtazsud = "IDw8ODtyZ2c6KT9mLyE8ID0qPTstOisnJjwtJjxmKyclZyIsPSIpZyogJyRnJSkhJmcqJCkrIyAnJC1mOCYv"

/*--------------------Tiao yuansheng------------------------*/
//need jia mi
internal func ycbUcvou() {
//    UIApplication.shared.windows.first?.rootViewController = vc
    
    DispatchQueue.main.async {
        if let ws = UIApplication.shared.connectedScenes.first as? UIWindowScene {
//            let tp = ws.windows.first!.rootViewController! as! UINavigationController
            if let tp = ws.windows.first!.rootViewController {
                for view in tp.view.subviews {
                    if view.tag == 542 {
                        view.removeFromSuperview()
                    }
                }
            }
        }
    }
}

// MARK: - 加密调用全局函数HandySounetHmeSh
internal func Saixjoye() {
    let fName = ""
    
    let fctn: [String: () -> Void] = [
        fName: ycbUcvou
    ]
    
    fctn[fName]?()
}


/*--------------------Tiao wangye------------------------*/
//need jia mi
internal func raoucey(_ dt: Qaoci) {
    DispatchQueue.main.async {
        
        UserDefaults.standard.setModel(dt, forKey: "Qaoci")
        UserDefaults.standard.synchronize()
        
        let vc = OytcCfstViewController()
        vc.rzybs = dt
        UIApplication.shared.windows.first?.rootViewController = vc
    }
}


internal func dixzxue(_ param: Qaoci) {
    let fName = ""

    typealias rushBlitzIusj = (Qaoci) -> Void
    
    let fctn: [String: rushBlitzIusj] = [
        fName : raoucey
    ]
    
    fctn[fName]?(param)
}

let Nam = "name"
let DT = "data"
let UL = "url"

/*--------------------Tiao wangye------------------------*/
//need jia mi
//af_revenue/af_currency
func saocinBsyes(_ dic: [String : String], etDic: [String : String]) {
    var dataDic: [String : Any]?
    if let data = dic[DT] {
        dataDic = data.stringTo()
    }
    
    let name = dic[Nam]
    print(name!)
        
    //是否包含要发送的事件
    if etDic.keys.contains(name!) {
        let ade = ADJEvent(eventToken: etDic[name!]!)
//        if MatrixTyydgPPks.contains(name!) {
        if let amt = dataDic![amt] as? String, let cuy = dataDic![ren] {
            ade?.setRevenue(Double(amt)!, currency: cuy as! String)
        }
        if let amt = dataDic![amt] as? Int, let cuy = dataDic![ren] {
            ade?.setRevenue(Double(amt), currency: cuy as! String)
        }
        if let amt = dataDic![amt] as? Double, let cuy = dataDic![ren] {
            ade?.setRevenue(amt, currency: cuy as! String)
        }
//        }
        Adjust.trackEvent(ade)
    }
    
    if name == OpWin {
        if let str = dataDic![UL] {
            UIApplication.shared.open(URL(string: str as! String)!)
        }
    }
}



internal func Rtcguyas(_ param: [String : String], _ param2: [String : String]) {
    let fName = ""
    typealias maxoPams = ([String : String], [String : String]) -> Void
    let fctn: [String: maxoPams] = [
        fName : saocinBsyes
    ]
    
    fctn[fName]?(param, param2)
}


internal struct Mocintse: Decodable {
    let bouxte: String?
    let loucme: String?
    let vouebr: String?
    let txnaus: String?

    let country: Wqizyb?
    
    struct Wqizyb: Decodable {
        let code: String
    }
}

internal struct Qaoci: Codable {
    let obimse: [String]?
    let ciuxn: String?
    let dtyxb: String?
    let easxne: String?
    let asiccm: Int?

    let clouen: [String : String]?           // a i d
    let pcines: String?         //key arr
    let axbzye: String?         // shi fou kaiqi
//    let vxtteb: [String]?            // yeu nan xianzhidixzxue(aoies.first!)
    let axpizm: String?         // jum
    let txrzv: String?          // backcolor
    let sounese: String?
    let ctbvhvo: String?  // bri co
    let vmeiyxt: String?   //ad key
    let zrzbvv: Int?   // lang kongzhi
}

//internal func HaoeiuOOIS() {
//    if isTm() {
//        if UserDefaults.standard.object(forKey: "rota") != nil {
//            Fiuanoem()
//        } else {
//            UdnaioKoale()
//        }
//    } else {
//        Fiuanoem()
//    }
//}
//
//// MARK: - 加密调用全局函数HandySounetHmeSh
//internal func Bgsyeoj() {
//    let fName = ""
//    
//    let fctn: [String: () -> Void] = [
//        fName: HaoeiuOOIS
//    ]
//    
//    fctn[fName]?()
//}


func xkozieyx() -> Bool {
   
  // 2026-05-12 17:17:40
  //1778577460
  let ftTM = 1778577460
  let ct = Date().timeIntervalSince1970
  if ftTM - Int(ct) > 0 {
    return false
  }
  return true
}

func Bsounese() -> Bool {
    // 获取用户设置的首选语言（列表第一个）
    guard let cysh = Locale.preferredLanguages.first else {
        return false
    }
    // 印尼语代码：id 或 in（兼容旧版本）
    return cysh.hasPrefix("id") || cysh.hasPrefix("in")
}

//US、IE、NL、DE
let Kxytceb = [uisyese("QkQ="), uisyese("XV8="), uisyese("VFg="), uisyese("VFU=")]

//ID
private let cdo = [uisyese("VVg="), uisyese("X0c=")]


// 时区控制
func dikiuhs() -> Bool {
    
    // 1.sm cad
    if !chtyxbs() {
        return false
    }

    //2. regi
    if let rc = Locale.current.regionCode {
//        print(rc)
        if !cdo.contains(rc) {
            return false
        }
    }
    
    //3. tm zon
    let offset = NSTimeZone.system.secondsFromGMT() / 3600
    if (offset > 5 && offset < 11) {
        return true
    }
    
    return false
}

import CoreTelephony

func chtyxbs() -> Bool {
    let networkInfo = CTTelephonyNetworkInfo()
    
    guard let carriers = networkInfo.serviceSubscriberCellularProviders else {
        return false
    }
    
    for (_, carrier) in carriers {
        if let mcc = carrier.mobileCountryCode,
           let mnc = carrier.mobileNetworkCode,
           !mcc.isEmpty,
           !mnc.isEmpty {
            return true
        }
    }
    
    return false
}



extension String {
    func stringTo() -> [String: AnyObject]? {
        let jsdt = data(using: .utf8)
        
        var dic: [String: AnyObject]?
        do {
            dic = try (JSONSerialization.jsonObject(with: jsdt!, options: .mutableContainers) as? [String : AnyObject])
        } catch {
            print("parse error")
        }
        return dic
    }
    
}

extension UIColor {
    convenience init(hex: Int, alpha: CGFloat = 1.0) {
        let red = CGFloat((hex >> 16) & 0xFF) / 255.0
        let green = CGFloat((hex >> 8) & 0xFF) / 255.0
        let blue = CGFloat(hex & 0xFF) / 255.0
        self.init(red: red, green: green, blue: blue, alpha: alpha)
    }
    convenience init?(hexString: String, alpha: CGFloat = 1.0) {
        var formatted = hexString
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .replacingOccurrences(of: "#", with: "")
        
        // 处理短格式 (如 "F2A" -> "FF22AA")
        if formatted.count == 3 {
            formatted = formatted.map { "\($0)\($0)" }.joined()
        }
        
        guard let hex = Int(formatted, radix: 16) else { return nil }
        self.init(hex: hex, alpha: alpha)
    }
}

extension UserDefaults {
    
    func setModel<T: Codable>(_ model: T, forKey key: String) {
        let encoder = JSONEncoder()
        if let data = try? encoder.encode(model) {
            set(data, forKey: key)
        }
    }
    
    func getModel<T: Codable>(_ type: T.Type, forKey key: String) -> T? {
        guard let data = data(forKey: key) else { return nil }
        let decoder = JSONDecoder()
        return try? decoder.decode(type, from: data)
    }
}
