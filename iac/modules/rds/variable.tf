variable "name" {
  description = "DBインスタンス名"
  type = string
}

variable "engine" {
  description = "DBエンジン (mysql, postgresql, oracle)"
  type = string
}

variable "engine_version" {
  description = "DBエンジンバージョン"
  type = string
}

variable "instance_class" {
  description = "インスタンスクラス"
  type = string
  default = "db.t3.micro"
}

variable "username" {
  description = "ユーザー名"
  type = string
}

variable "password" {
  description = "パスワード"
  type = string
}

variable "db_name" {
  description = "データベース名"
  type = string
}

variable "allocated_storage" {
  description = "初期ストレージ容量（GB）"
  type = number
  default = 20
}

variable "max_allocated_storage" {
  description = "最大ストレージ容量（GB）"
  type = number
  default = null
}

variable "storage_type" {
  description = "ストレージタイプ"
  type = string
  default = "gp2"
}

variable "publicly_accessible" {
  description = "パブリックアクセス有効/無効"
  type = bool
  default = false
}

variable "skip_final_snapshot" {
  description = "RDSインスタンス削除時のスナップショット設定 (trueだとdestory時にバックアップが残らない)"
  type = bool
  default = true
}

variable "vpc_id" {
  description = "VPC ID"
  type = string
}

variable "subnet_ids" {
  description = "RDSサブネットリスト"
  type = list(string)
}

variable "ingress" {
  description = "インバウンド(受信)トラフィックのルール"
  type = object({
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  })
}

variable "eggress" {
  description = "アウトバウンド(送信)トラフィックのルール"
  type = object({
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  })
}
