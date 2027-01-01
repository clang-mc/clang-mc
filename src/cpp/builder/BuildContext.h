//
// Created by xia__mc on 2026/3/7.
//

#ifndef CLANG_MC_BUILDCONTEXT_H
#define CLANG_MC_BUILDCONTEXT_H

#include <set>
#include <string>
#include "utils/Common.h"
#include "ir/values/Register.h"

class BuildContext {
public:
    struct DotTable {
        std::string dest;
        i32 first, width;
        std::vector<i32> weights;
        [[nodiscard]] bool singleRow() const { return weights.size() == static_cast<size_t>(width); }
        [[nodiscard]] std::string reference(size_t id) const {
            return "std:vdot/" + std::to_string(id) + (singleRow() ? "/0" : "");
        }
    };
private:
    std::vector<DotTable> dotTables;
    std::string startFunc;
    std::vector<i32> staticData;
    bool cAbi = false;
    bool usesFloatRegisters = false;
    // Initialized once by the ABI v2 data loader, before any C initializer.
    std::set<i32> scoreConstants;
    std::set<std::string> heapRegisters;
    // One source leaf per binary32 conversion. Build the provider trees after DCE.
    HashMap<std::string, Json> floatCodecSources;
    std::vector<std::string> cInitializers;
    std::shared_ptr<Register> staticBaseReg;
    // 编译期累积的内部（非 export/extern/api）函数 mc 名（ns:path 形式），
    // 供 Obfuscator 识别哪些函数可被重命名混淆（McFunctions 文本层已丢失标签修饰信息）。
    HashSet<std::string> internalFunctions;
    // 编译期累积的 export 函数 mc 名（ns:path 形式）。export 保留书写原名（不重命名），
    // 但对后优化器视为可裁剪/可内联的内部函数；api/extern 为永久根，不登记于此。
    HashSet<std::string> exportedFunctions;
public:
    explicit BuildContext() noexcept = default;

    DATA(StartFunc, startFunc);

    DATA(StaticData, staticData);
    DATA_POD(CAbi, cAbi);
    DATA_POD(UsesFloatRegisters, usesFloatRegisters);
    GETTER(ScoreConstants, scoreConstants);
    GETTER(HeapRegisters, heapRegisters);
    GETTER(FloatCodecSources, floatCodecSources);
    GETTER(DotTables, dotTables);
    GETTER(CInitializers, cInitializers);

    // Physical slots. Raw assembly retains its original zero-based layout.
    static constexpr size_t CStaticBase = 0x4000;
    static constexpr size_t CHeapBase = 0x20000;
    [[nodiscard]] size_t staticBase() const noexcept {
        return cAbi ? CStaticBase : 0;
    }

    DATA(StaticBaseReg, staticBaseReg);

    DATA(InternalFunctions, internalFunctions);

    DATA(ExportedFunctions, exportedFunctions);
};

#endif //CLANG_MC_BUILDCONTEXT_H
