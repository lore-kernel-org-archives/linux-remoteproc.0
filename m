Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854076;
	b=HQQGnTduYOXAwNA0tmP1J6ML4OuePPYEDC3iO9KycWigHmj+ezhYxVQR1nq/uQ6NQJU6
	 QcXotaNnKa34Z4yna7hlPL+7kyghhgc7JSXIJNnZRLBZCTIMsqgC3X0yjV4pTvDmMVUk4
	 h0qX3L9EzfU5xL3WpAO/2UUCSDjN+FOdGDxsvfAiJ/JPSpYkv+XcEnpmoad2yto7HEVHQ
	 f48JtZjvHrPIAW1i53p07nGvKd4wtXDUdK7w+OTZ8lJ0OhLNicTKshXPZTb0zmHYk5a8T
	 u/rr0j9lHagrkE/uzuvXp1VxNtlHjz/TGbFEMqcAFBLN6DiRCxG7ppkBxq4ieZkyOEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=wPynsdymzCB2zkTjTwGShJ/E1SsjcvhKXhrs/6eFDBQ=;
	b=k/NMfPnHa9f8cf0ljoFjMU1J8NxzYmXS8LRmgQMqLDmSoYBg7irZPRtTHh2hmLT7EM0l
	 IHXc+EX5HoIB5uthFXmFYCJwSkkvuQv8fvdTpdo/FQVBbA0GZFsX3UPWiXTe+fRPaEgNM
	 EjYPvdhrlFexU3EqgNmGBNZquo3jPsITZNOA8rhWwhWPGXK++WlDtVch8Hs8O7YsWZZ1P
	 IwKOqGpa8QwZxqAbj4Lat4c50Oc8WWCiECTSS0AlpwNM7cAIZPjmZ+NtwtIQWrMaapzHj
	 h9vK6Cq5w+QuYyoiZb/Ney8AewJpYRDLdpWXNs4Kpd8WOsC9IpR4CJgFjpVO/SNrjVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mez3NPkP;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB8D0606A33A
	for <linux-remoteproc@vger.kernel.org>; Wed,  9 Dec 2026 22:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB8D0606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mez3NPkP
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c559cc3d4a9so168944166b.3
        for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 14:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854074; x=1797458874; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wPynsdymzCB2zkTjTwGShJ/E1SsjcvhKXhrs/6eFDBQ=;
        b=Mez3NPkPXHx55391F+nXW5CMf5nDW0CQiSYmvKhxPQdWcgslTACbcpCOgOqiBr1R3h
         FFF4pdoST+/xD63PmjwSwYb2ZeV65SwScDGqUKmsS9oj5tAnYk9uQ487AjCjKWwQdo/D
         Ld8i3Gg7aHTcYL2Lk2vSU86u2vBQqhNFGnL16QLE+rENyS5+e+eG/xiNBd8RhegkE/S/
         0URebHNRF62wVXWaKHCxppOz2to0xteKXvkRHL0WjXUBakpDzJ9JF2GAryhTBvUc3EKr
         ldbZ4zE5rBoBki3sT6fVaNjmPaCjm1gSvUhtevFR7gUakpcHdLLuLWoGCIztIeUEecmY
         QnBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854074; x=1797458874;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wPynsdymzCB2zkTjTwGShJ/E1SsjcvhKXhrs/6eFDBQ=;
        b=v2kkT0UKXiTVdiXq9BvR5d/6DeDHuf/X9j4EHoADo1eM0oEfcNJ+4/59M1Zjy1lZBc
         BnhN5VKaVTC/D5EBHMrv6JJzM7wOVPHdiEOkDLXOtXWR10HkofD9eAv/+vAcrrJ4w1u0
         7QfPkFfq9HNYyTaw1OYYWduzKoQ/UURlwGCmDxV2+utanbW3YZkJPrFOQfDRiAPIfXPF
         kxflJnaNfW30pch9Unp7FLRa7/RAWXAUU54pKFFrTVGArWqL2Vk27gQO+ohrB/sn2/vD
         b+wJewmCP8QhOatQ9FyeSPBtE1sVhE9TEEYuMhHEspITP/5Au4PZ21Eefs7LDtnaKRvN
         yj7g==
X-Forwarded-Encrypted: i=1; AL+hErHBZjxdx0hQ0LP0eR9L8ao0uXjx/As4jEp3RizKhuiIHwGxtGsSfct5XfsRy4UKoSWPHRJgL/fdhGWzxbAhpPbX@vger.kernel.org
X-Gm-Message-State: AB4q+uGcEHBvnDJ3rsN9/FIyQueq6pnx+cPH7f5a48FwfTtRK/tdFr9B
	KoZJRV1PN5/n8JUkF5iI3jsGqr9IMMGmbxRz8zVerc/mDyZ1/iMECeQC
X-Gm-Gg: AZFdTZcpbYnkEFcqA4PLf9V0QcDnssJic4JufvnZeaA3RaWpCtVk9fQhayhv4w8T06E
	7ghOAocOKRY7h9DvrwrwWKSbiExPu4CTAyqnwgxft6wd6e7PsOzEZj/bgM7XGFnRAeG2FHghIRI
	I0ML56ti78vuMAL/ya2duovFqRXSdh55U7vwvRW0Ty42mugBkeDO8Cve7sk/I0o1WXfI6J3QEC2
	pVXfIUi4ibbKbHkSEgVvqqVXvDlOEczhKcFYNohAHBrzVdYiV4bi91d9tqeRXwIm21hsVUpXUPj
	BHFFRHsTAY0pIMpYUtfnnjYVz8fWXakzUPW+ZNYgFWdBI0LNpRD/0Anwd2D2WysSVnT0+EEBNpB
	iDDC9MPklCXKLi0xSefQ9H1P7Wm80thCcxKhKm+tPPQmmOZlBa9B3awbrSBk+qKYKghVhMTo/M7
	Rn8LemCuk3eeQy6CxArtB2csbJjhk37oOHOyuQzH3d0I8j8DwCFS2i279EJnWcep4gJ9fDP4GJ9
	yzsOyd51vi8MigSb5evY/jiLxXOZwhw39A0D+4Yh2UFqBn3a7Aod+T7PYXKX8C5Q5XJ/VyU3sa+
	Zh26wwW6o5HbrpJUpzD4qs0gRsLVJjNNZaLLJv57YmdokjiAa2WVZCRkrIcRSAuM
X-Received: by 2002:a17:906:ae03:b0:c51:24ea:2bd with SMTP id a640c23a62f3a-c55961dfeaamr235395166b.39.1796854074129;
        Wed, 09 Dec 2026 14:07:54 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm116321966b.20.2026.12.09.14.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:07:53 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Thu, 10 Dec 2026 00:07:42 +0200
Subject: [PATCH v3 7/7] arm64: dts: qcom: sm7125-samsung: enable
 remoteprocs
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
Message-Id: <20261210-sm7125-samsung-remoteprocs-v3-7-1362e367ffa3@gmail.com>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Erikas Bitovtas <erikas99876@gmail.com>, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.15.2

Enable ADSP, CDSP, IPA, MPSS remoteproc and Venus video codec nodes
for Samsung Galaxy A52 and A72, and list firmwares needed for them.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts   | 28 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts   | 28 ++++++++++++++++++++++
 .../arm64/boot/dts/qcom/sm7125-samsung-common.dtsi |  5 ++++
 arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi |  1 +
 4 files changed, 62 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
index ecba5be8164e..5348c328b70c 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
@@ -15,6 +15,34 @@ / {
 	qcom,board-id = <0x22 0x6>;
 };
 
+&ipa {
+	firmware-name = "qcom/sm7125/samsung/a52q/ipa_fws.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp {
+	firmware-name = "qcom/sm7125/samsung/a52q/adsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_cdsp {
+	firmware-name = "qcom/sm7125/samsung/a52q/cdsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_mpss {
+	firmware-name = "qcom/sm7125/samsung/a52q/modem.mbn";
+
+	status = "okay";
+};
+
 &rmtfs_mem {
 	reg = <0x0 0xf4f00000 0x0 0x202000>;
 };
+
+&venus {
+	firmware-name = "qcom/sm7125/samsung/a52q/venus.mbn";
+};
diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
index f18d03de1585..65aad0f4de4c 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
@@ -15,6 +15,34 @@ / {
 	qcom,board-id = <0x22 0x5>;
 };
 
+&ipa {
+	firmware-name = "qcom/sm7125/samsung/a72q/ipa_fws.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp {
+	firmware-name = "qcom/sm7125/samsung/a72q/adsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_cdsp {
+	firmware-name = "qcom/sm7125/samsung/a72q/cdsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_mpss {
+	firmware-name = "qcom/sm7125/samsung/a72q/modem.mbn";
+
+	status = "okay";
+};
+
 &rmtfs_mem {
 	reg = <0x0 0xf3700000 0x0 0x202000>;
 };
+
+&venus {
+	firmware-name = "qcom/sm7125/samsung/a72q/venus.mbn";
+};
diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
index 8ad5d3947f59..4b7c31db0c4c 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
@@ -13,6 +13,7 @@
 #include "pm6150.dtsi"
 #include "pm6150l.dtsi"
 
+/delete-node/ &cdsp_mem;
 /delete-node/ &rmtfs_mem;
 /delete-node/ &ipa_fw_mem;
 /delete-node/ &tz_mem;
@@ -585,6 +586,10 @@ &qfprom {
 	vcc-supply = <&vreg_l11a_1p8>;
 };
 
+&remoteproc_adsp {
+	memory-region = <&adsp_mem>;
+};
+
 &sdhc_2 {
 	vmmc-supply = <&vreg_l9c_2p95>;
 	vqmmc-supply = <&vreg_l6c_3p0>;
diff --git a/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi b/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi
index b9cff60efe6f..8703dcd0021a 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi
@@ -13,6 +13,7 @@
 #include "pm6150.dtsi"
 #include "pm6150l.dtsi"
 
+/delete-node/ &cdsp_mem;
 /delete-node/ &ipa_fw_mem;
 /delete-node/ &rmtfs_mem;
 

-- 
2.56.1

