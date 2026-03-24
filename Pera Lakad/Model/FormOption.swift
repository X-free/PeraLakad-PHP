//
//  FormOption.swift
//  Pera Lakad
//
//  Created by ice on 2025/8/18.
//
enum MischiefType: String {
    /// 选择框（对应后端值 "goworkk"）
    case select = "goworkk"
    /// 输入框（对应后端值 "goworkl"）
    case txt = "goworkl"
    /// 地址选择器（对应后端值 "goworkm"）
    case citySelect = "goworkm"
}


// MARK: - 单选框选项模型（嵌套模型示例）
class FormOption: BaseModel {
    /// 单选框显示文本
    var absolutely: String?
    /// 单选框对应的值
    var foundation: String?
    /// 选项图标
    var hateful: String?
}

// MARK: - 表单项目模型（包含嵌套模型）
class FormItemModel: BaseModel {
    /// 未知属性（业务相关）
    var revealing: Int?
    /// 注入的分类信息
    var injected: String?
    /// 提示文字
    var characters: String?
    /// 唯一标识（保存时作为key）
    var yu: String?
    /// 输入框类型
    var mischief: String?
    /// 键盘类型（0:全键盘，1:数字键盘）
    var seduce: Int?
    /// 单选框选项数组（嵌套模型）
    var shape: [FormOption]?
    /// 未知属性
    var stele: Int?
    /// 未知属性
    var ordinary: Int?
    /// 认证状态文字
    var sophisticated: String?
    /// 未知布尔属性
    var spirits: Bool?
    /// 回显用的value
    var vary: String?
    /// 保存时作为value
    var foundation: String?
    /// 未知属性
    var specifics: Int?
}

class FormListData : BaseModel {
    var consume: [FormItemModel]?
}

class FormBankListData: BaseModel {
    var injected: String?
    var foundation: Int?
    var consume: [FormItemModel]?
}

class FormBankRootData: BaseModel {
    var consume: [FormBankListData]?
}
