Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507928;
	b=qaLDGg14cdfnrWQsglLrxGZSggCPqWd7rVOS7xfWfT6338GUbqI4bHjNvVQfDYXiLnB2
	 iqz11NyzfeSFb0rH8RwQZmGFUZj9/KjCplgulcMut/b3ihAE0RtLcOSaa3V6CCtHuFjF1
	 3VSJBO9dcemjT39pXuYXVT5qSK8G97NqPJsOxiaCr9iEI6UED6VwDAW8YNytPYyiGqyLA
	 X6f9Ks7c1GW+mJLFNcTP/5UnmJwhC5p7Xkz03e/vbdN81EkJYfIuEwl9BtVpZexMbsGhE
	 y9cRYjS4XB9tosxgVsWp8daw7PmSB2wb+MGljSJ3vdcuWnE7Pm9Z/gW1chsjcR6sUbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=qO0KLDmWYoLku+EMyFSJxSpP+DyMgIly20ZsndMFuF4=;
	b=rPygXdur0BGWNvtbx1Oe83SaDglxx6gwNzsfBlpDrF1OzkUJHGEwaGFwjzXdBnk+2Ww5
	 XYSAfcjvYysOEUcTMENEvRJ6/+yFtHCvm8tk+O100Yb2LpOdbHSwiegnq9vUHu0gxfOld
	 Y97CsLR5HGeObwgdj0ZmPNyqJWsObtQq4NrbjkfwA/BtnxtuWvYCnDA4207AVtVD7zxjA
	 /vK8FTi3wMmRAAdavHjPfohEGh+aTznwBC6a3lMGcFzyR4fpLR2SknPbViFpE6MTlMopa
	 0CN1NhtuAgEPfEGRDRw6B4bdtyBIP2+IPqAKjYd2vD9tu8uB9Nwkmiqta2SvIUhZyHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uo2UQQdT;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15304606A687
	for <linux-remoteproc@vger.kernel.org>; Tue, 29 Dec 2026 01:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15304606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uo2UQQdT
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so2391063b3a.1
        for <linux-remoteproc@vger.kernel.org>; Mon, 28 Dec 2026 17:32:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798507927; x=1799112727; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qO0KLDmWYoLku+EMyFSJxSpP+DyMgIly20ZsndMFuF4=;
        b=Uo2UQQdTmCNhwKCzcuOyLlAttigrslJgjrDroVwq+wRuu2rxC2GWtmguolx1HKiQru
         VxHHmXN3QfV7aGyJ8a8uF3g4NbitKH9C/wFG9vd4LbdmdXvHeEVBDhhjF5U1X6uuUQm6
         7RlNWeZOju2MZHEchPVnb+KlIbwQ/V3tdFC1p5qqHtKEIAPX2i9scuOLqrs9NjiuIbEq
         fzIExLTsgbUlS5nhV9styYDcMQd8gOzLzu77eqY2lkDEQJMoNp5rnGzpUZC3MRyaConT
         IHV5zMSdDTw4nPtH98ZbUO0rhgEJ1cLjiwA6K3qwMvMq1s4X/IsLpFsw4VMhh8EuuUin
         Nw4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798507927; x=1799112727;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qO0KLDmWYoLku+EMyFSJxSpP+DyMgIly20ZsndMFuF4=;
        b=ijGXgv9IAxTfGwL38gEmalzfVb0w2MfoTeFdY970fqVUwW9t390wdoJLyn3I9f3zTT
         OaV6UqUhugMT7rrDiWml97pYgnCPCUneBpZ8PN0rjPWQDgFkgt5DIpfmOGUEcaZZJU8t
         Wb6s+942RdGYf1/nxN9MdpC+YLd1aYJeFbz3wyEF4nTLh+ocIb/yoA/2N81N6RCnDWkD
         94RWCa8kyTGLCgeCLD/qbaUSmVm9GJUIKBxoU9HnuDNjdYG6R1YDNCst29nOp/mNsReg
         XnRX0x+1IBEZF7Y0jHWyb7EPrVlW7FV+n9rszRwCXIFu7VC112cn6wPlI9i3xcc0ekcS
         Ewbg==
X-Forwarded-Encrypted: i=1; AL+hErGa5drBYGXcTmFKZGAjSryp/M0CkK4VYCPzzlzEzVbWXcvnDbwKuHSohSYUOvjKdwzIjdESqHPimF23eWfbHHVj@vger.kernel.org
X-Gm-Message-State: AB4q+uGztuSoy1rN3ktivcYVMN6jgfkZhdHFtvi9k61jZ61PxvB0z5RX
	0B3pVWU5wycarm1Ps0LHquArJnYblNbO+xi6Kt9HCtjfPBFNY1p+C+Lk
X-Gm-Gg: AZFdTZcvoOX2lsyf1XQvCTSCI3Q185yagKzathi33XllF4qjavcFlcjuX2BtvKdOlgN
	wG+6Vwb7on+0x7rqUuNAgJP2XsHULnY7PiJDaLx+v78UoV+TIL3Qh8RxOfsyHdETkqTypxg/gNi
	rLQbGN4xgniUSR+lCAuUVDEif6PN5WtlqyMgEjlBYLbLKRizSlrPg0HESfv64L4T4mmcSLGz4xI
	O0laaRxXrU0Vx+bVbH5KJSJ1wVnwBZDi7PgPKDu1NVovZlnpI97UQ3dQZKbLla0oWW8ZRJtq7/2
	thMVSBiC/YBK3k/y2scBcDa64NOYAuM58pJJ7VnMFBHFxxzUlwoBVnRPmys9xKBwgYzk18CB4i3
	095dku6uRMedk+VL6EyRXmZdrS2WIyBuG6jowynczf1nqWvAlcl0VhE+muTYQgQWgGxa1FjHDlf
	RHfzJrfJ4pMRGQBAswRyQck9PbPXlX/J60ViL8q5cBDvdss7kRK/BCG4/pqqMi4z99xG0DizQ/n
	f98wFdW4lNBEE6iE0gaiXlnidH5eyefvsdr7nyvSQz4xdnWkAwRJzD67nZkTgZTMDfmq7n46jjY
	vwcIOg71UeRF2vwW5lhOFl2K+3anvuOvN6TDOq0QPXOuVVS0mt5pGjAJA1UzSgjtqTXgrkQp9k+
	Iig52K4t88zuYPQ2bBF1zsR42HlcY+UikqVn0NEGU
X-Received: by 2002:a05:6a00:9084:b0:8ef:1a72:f737 with SMTP id d2e1a72fcca58-8f274db100amr15085656b3a.54.1798507927066;
        Mon, 28 Dec 2026 17:32:07 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm21647584b3a.35.2026.12.28.17.32.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:32:06 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Mon, 28 Dec 2026 17:31:42 -0800
Subject: [PATCH v2 4/5] remoteproc: qcom_q6v5_pas: fail early without
 get_rsc_table
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-mica-adsp-v2-4-4605bb83dce9@gmail.com>
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
In-Reply-To: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
To: Sumit Garg <sumit.garg@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Srinivas Kandagatla <srini@kernel.org>, 
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, dri-devel@lists.freedesktop.org, 
 linux-remoteproc@vger.kernel.org, Chia-I Wu <olvaffe@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1812; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=ydMuu/toVjPU9OZ3qu408Mit7uoP2WHEJ/hDYsMLarQ=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNnGvP3Xs9J+cr3qOKn3S61040OW1kdynZtleA7PYrnnV
 HtVRmRLRykLgxgXg6yYIstOpc9fAzMKL98RblwHM4eVCWQIAxenAEzk2jRGhgkOB1YlTMzY8MJx
 ofjmfdySSo9dD55lz/jnmhd5UHrGKSGGP3w5k98p+TBnOiam6h4VdPvNlbzrqcq8pdc45zFvsZn
 fygYA
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831

When rproc->has_iommu is true, qcom_pas_parse_firmware requires PAS
get_rsc_table. Fail early when get_rsc_table is unavailable.

Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index ff2483529d739..50c454ba466f5 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -914,6 +914,7 @@ static int qcom_pas_probe(struct platform_device *pdev)
 	struct device_node *node;
 	const char *fw_name, *dtb_fw_name = NULL;
 	const struct rproc_ops *ops = &qcom_pas_ops;
+	bool use_tzmem;
 	int ret;
 
 	desc = of_device_get_match_data(&pdev->dev);
@@ -948,6 +949,17 @@ static int qcom_pas_probe(struct platform_device *pdev)
 	}
 
 	rproc->has_iommu = of_property_present(pdev->dev.of_node, "iommus");
+	use_tzmem = desc->needs_tzmem;
+
+	if (rproc->has_iommu) {
+		if (!qcom_pas_is_get_rsc_table_available()) {
+			dev_err(&pdev->dev, "PAS get_rsc_table required\n");
+			return -EOPNOTSUPP;
+		}
+
+		use_tzmem = true;
+	}
+
 	rproc->auto_boot = desc->auto_boot;
 	rproc_coredump_set_elf_info(rproc, ELFCLASS32, EM_NONE);
 
@@ -1022,9 +1034,9 @@ static int qcom_pas_probe(struct platform_device *pdev)
 
 	qcom_add_ssr_subdev(rproc, &pas->ssr_subdev, desc->ssr_name);
 
-	pas->pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
+	pas->pas_ctx->use_tzmem = use_tzmem;
 	if (pas->dtb_pas_id)
-		pas->dtb_pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
+		pas->dtb_pas_ctx->use_tzmem = use_tzmem;
 
 	if (desc->early_boot)
 		pas->rproc->state = RPROC_DETACHED;

-- 
2.98.0.rc2.307.g244b56dba8-goog

