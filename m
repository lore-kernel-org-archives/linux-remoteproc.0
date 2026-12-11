Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007704;
	b=G6/I8qRetiuCgaPiv0RXNStZ/4YKsJe8XK+bMUbCAHgOOdfBGVRAMlq7KgcJG5vB751M
	 /oAkxBBW8JwbzHdu0aKKlamCEgM1KpFH+O2F+tLZcOfjrEOQnJS26uxfUzf+N47we9fIL
	 J83wf5Y00TCeaju86RSlh5pCeR4ZxBOm4+rnF+jExUe9lHkWJY20Q85PodaGbdiWFiSCL
	 5CTEoK430RxA2KWACgzOqgc5kLGC2Q1cA/pe0SoFMrplv6vrgaYvudvRbWZcSEbROaeeM
	 VlCKKH24SDgag4MNyS7cX7CZvrjFfPXraO09gjb0jhIE+WCUE7HQJs8LXJZbfu2oA+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=dzvvwogwIyDzJU2ZkkS6pMwGxQuK6WUNoc2J3tEfDF4=;
	b=fq17EfTF5kTMC3CvBRtwUQfXaT33nXBbas61ztzYJl2oGRLdpEX26utA2Z30G60mXt1f
	 3LEEEfwLwpIjzXFQGekbDcqLuKNMGsjx2V185BndajSDC2S5JsjWPCnG3+6yMEnRQWh9t
	 V+3TMBTVzOx7SqP/7PvFlEuykiOsNQzw/z3pTqWWo/4OJ4/mxYGt3UrhGw8POTRU1BaMp
	 sISvx7BtMVUlTsH4nj27lDs4G1bEsBx8eu+sTbUhRtnOruPFGhtjOzk/4ynM52xcAneFZ
	 YOwlMHsmg3r/XP37l8szL/WFf+w8TNACY28Wi5jekQtdcKNchLwodNyiSbvFHa0yQ+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrMooqCb;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7BE7606A336
	for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 16:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7BE7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrMooqCb
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so1092159a12.1
        for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 08:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007702; x=1797612502; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dzvvwogwIyDzJU2ZkkS6pMwGxQuK6WUNoc2J3tEfDF4=;
        b=BrMooqCbR7hB1k6fH/m0vX2vxG1Pkt30NUzxUNgpmZJHoz5zISoSfkRFI5xW2J7Sre
         9phBEEsQ6eYGUoUrZ90OFVl9DUDzMpsN33p7109Ak0Usmjr5YbsEL386HT2SKOnFILrf
         XjT+VCxEXK1QMLIW+87zxfP8+T+OXa14tOtV1vTG3kvTIVSxeSX8gH0RwWzeYAZk8CO3
         nSnvuqIq5E2EnrkJt/Spe5AmIkJlgNa9UxRn3scJTRJk0A8Twsm4L08596ilOcJz+PWj
         ZWQj+UcPla5kL3oiHH9DznhuUc1r0Py0KcDpaWpaAf6awu9AEchKU5Hptk4/kvcTcwkT
         CAxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007702; x=1797612502;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dzvvwogwIyDzJU2ZkkS6pMwGxQuK6WUNoc2J3tEfDF4=;
        b=SjAb7YWApY6YRbOG3kia6TwPqe7W9fSuglY3rdlBntPoCUOEzPwTRWHRmxBOLVi3hj
         ObOSdulp5l9aGYndRs/G5ThSqGrrdbKTKmsxEK/aGRKn0n0ns3YyJdMBlD/gXG53Q4YC
         IB+zVD6DIh2u9jE3lyfqjJbOZQyoaVPelc5rqJ5U5t7qrdeBbDQDeZBxpdIV/Ci/K6a7
         zf6a02FA2j25qaK4l+8Lc9+IyxdSx5GmBJMqja2zOuTsBfJrK6v8s0boivLaRxmhQSGk
         DNWgbsdC7nYCzdwLxjvww3OOtrdlgzSDUtKT6dLTh8btTEYiHEzFbik6s6SqDIW26xwM
         ghVA==
X-Forwarded-Encrypted: i=1; AL+hErE9NnnQFg/yUsvgbyWsZCjHGCLuJLu1wPc6wByYUhweXWe3ED+FsRziztOmnADiAVZOd15taOowOQpgOpM6lEKE@vger.kernel.org
X-Gm-Message-State: AB4q+uEorZngEolBm5LAZ5SqCba8FRXuIVbjvU2VZvpbR/8i4pfENPcE
	jEtuI69JktpHwFqHGEZkc+Svc0mppnM4QJkv6M5KANf8tqRnhT2SwjGQ
X-Gm-Gg: AZFdTZf4Nd+T/9P5cQMn6XovC85RV4knR3+C84SsNocAakOcHCxe/ucLJB7BBMt4q5Z
	FAlVrDZ/CEduZUv9kA9UvrXKvYEEwtqS1X2v+Dq5Llr/4nYuLfdVqKRs59rR2LaWWMNw7A6isDU
	pDzBIQAW1SnglaLbflk4T5ED2q6OWmYC1+czK4o9iKxqgqUB2FIf/Ji+VhLOhmrhMiVNZX5G8Xv
	8SfcIX+JLejJtg1Paw17Tzqcqpcvs5krMQtWWxnToXMptbgyE21dAcUvSDl70tfJSUPO6XYnqxh
	jKDialI771oDYvPD+zn23cNZNQJoKiChyxlMEcMK90iUuZoerrw1gyfSZGzDnUruVgBg24aNWjn
	EFlE2wCT/f2ay1EuQzKzbj+s4XogCWPcsSOP1Osp4quwyQuYGivdU+ClofT/hf1DnCKup4W1OI6
	BvFznYUGJpiHQvepZsm8ECYvqjgQ8nYPzjQwsu9JjN1O144d47+ghPT5dpzEj96RsqYKojccpSy
	ZodgqXAIs1BLbgCgH7/teTvtrvMUyu42AK6xXHB9p6yOKacSvavWoAMEDzHTuhDdZPSCR/zwoy8
	UBntgFSswsZq8fawK79V4Maq4wGsPoWykX4coh8rrBd5
X-Received: by 2002:a05:6402:c511:10b0:6ba:92c4:2314 with SMTP id 4fb4d7f45d1cf-6c16b071b80mr1601615a12.11.1797007702141;
        Fri, 11 Dec 2026 08:48:22 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:21 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:48:04 +0200
Subject: [PATCH v4 7/7] arm64: dts: qcom: sm7125-samsung: enable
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-7-6373edc3cf60@gmail.com>
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Stephen Boyd <swboyd@chromium.org>, 
 Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 stable@vger.kernel.org, Erikas Bitovtas <erikas99876@gmail.com>, 
 linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.15.2

Enable ADSP, CDSP, IPA, MPSS remoteproc and Venus video codec nodes
for Samsung Galaxy A52 and A72, and list firmwares needed for them.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts   | 28 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts   | 28 ++++++++++++++++++++++
 .../arm64/boot/dts/qcom/sm7125-samsung-common.dtsi |  8 +++++++
 3 files changed, 64 insertions(+)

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
index 8ad5d3947f59..0ac9e2b33c80 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
@@ -585,6 +585,14 @@ &qfprom {
 	vcc-supply = <&vreg_l11a_1p8>;
 };
 
+&remoteproc_adsp {
+	memory-region = <&adsp_mem>;
+};
+
+&remoteproc_cdsp {
+	memory-region = <&cdsp_mem>;
+};
+
 &sdhc_2 {
 	vmmc-supply = <&vreg_l9c_2p95>;
 	vqmmc-supply = <&vreg_l6c_3p0>;

-- 
2.56.1

