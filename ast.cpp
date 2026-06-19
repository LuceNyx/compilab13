// =============================================================================
// ast.cpp — Implementación de los nodos del AST
// =============================================================================

#include "ast.h"
#include "visitor.h"
#include <iostream>

// =============================================================================
// Exp
// =============================================================================

Exp::~Exp() {}

std::string Exp::binopToChar(BinaryOp op) {
  switch (op) {
  case PLUS_OP:
    return "+";
  case MINUS_OP:
    return "-";
  case MUL_OP:
    return "*";
  case DIV_OP:
    return "/";
  case POW_OP:
    return "**";
  case LE_OP:
    return "<";
  case GT_OP:
    return ">";
  case LEQ_OP:
    return "<=";
  case GEQ_OP:
    return ">=";
  case EQ_OP:
    return "==";
  case NE_OP:
    return "!=";
  case AND_OP:
    return "&&";
  case OR_OP:
    return "||";
  default:
    return "?";
  }
}

// =============================================================================
// BinaryExp
// =============================================================================

BinaryExp::BinaryExp(Exp *l, Exp *r, BinaryOp o) : left(l), right(r), op(o) {}

BinaryExp::~BinaryExp() {
  delete left;
  delete right;
}

// =============================================================================
// UnaryExp
// =============================================================================

UnaryExp::UnaryExp(Exp *o) : operand(o) {}

UnaryExp::~UnaryExp() { delete operand; }

// =============================================================================
// NumberExp
// =============================================================================

NumberExp::NumberExp(int v) : value(v) {}

NumberExp::~NumberExp() {}

// =============================================================================
// IdExp
// =============================================================================

IdExp::IdExp(const std::string &v) : value(v) {}

IdExp::~IdExp() {}

FieldAccessExp::FieldAccessExp(const std::string &object,
                               const std::string &field)
    : object(object), field(field) {}

FieldAccessExp::~FieldAccessExp() {}

// =============================================================================
// IndexExp
// =============================================================================
IndexExp::~IndexExp() { delete index; }
IndexExp::IndexExp(const std::string &name, Exp *index)
    : name(name), index(index) {}

// =============================================================================
// Stm
// =============================================================================

Stm::~Stm() {}

// =============================================================================
// AssignStm
// =============================================================================

AssignStm::AssignStm(Exp *target, Exp *expr) : target(target), e(expr) {}

AssignStm::~AssignStm() {}

// =============================================================================
// ExpListSize
// =============================================================================

ExpListSize::ExpListSize(std::string t, Exp *s) : type(t), size(s) {}

ExpListSize::~ExpListSize() {}

ExpMatrixSize::ExpMatrixSize(std::string t, Exp *rows, Exp *cols)
    : rows(rows), cols(cols), type(t) {}

ExpMatrixSize::~ExpMatrixSize() {
  delete rows;
  delete cols;
}

ExpMatrixVals::ExpMatrixVals(std::string t, Exp *rows, Exp *cols)
    : rows(rows), cols(cols), type(t) {}

ExpMatrixVals::~ExpMatrixVals() {
  delete rows;
  delete cols;
  for (auto value : values)
    delete value;
}

// =============================================================================
// ExpListVals
// =============================================================================

ExpListVals::ExpListVals(std::string t) : type(t) {}

ExpListVals::~ExpListVals() {}

ExpStructVals::ExpStructVals(std::string struct_name) : struct_name(struct_name) {}

ExpStructVals::~ExpStructVals() {}

MatrixAccessExp::MatrixAccessExp(const std::string &name, Exp *rowIndex, Exp *colIndex)
    : name(name), rowIndex(rowIndex), colIndex(colIndex) {}

MatrixAccessExp::~MatrixAccessExp() {
  delete rowIndex;
  delete colIndex;
}

// =============================================================================
// PrintStm
// =============================================================================

PrintStm::PrintStm(Exp *expresion) : e(expresion) {}

PrintStm::~PrintStm() {}

// =============================================================================
// IfStm / WhileStm
// =============================================================================

IfStm::IfStm(Exp *c, Body *t, Body *e) : condition(c), then(t), els(e) {}

WhileStm::WhileStm(Exp *c, Body *t) : condition(c), b(t) {}

// =============================================================================
// DoWhileStm
// =============================================================================

DoWhileStm::DoWhileStm(Body *body, Exp *cond) : b(body), condition(cond) {}

// =============================================================================
// BreakStm
// =============================================================================

// Constructor generado implícitamente

// =============================================================================
// SwitchStm
// =============================================================================

SwitchStm::SwitchStm(Exp *expr) : e(expr) {}

// =============================================================================
// VarDec
// =============================================================================

VarDec::VarDec() {}

VarDec::~VarDec() {}

StructDec::StructDec() {}

StructDec::~StructDec() {}

// =============================================================================
// Body
// =============================================================================

Body::Body()
    : declarations(std::list<VarDec *>()), StmList(std::list<Stm *>()) {}

Body::~Body() {}
