Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854067;
	b=eyXgKfwHz4tSQcv6sZQZXmwRodAI27FDtJYUWhlopHDRc6cVVjSkBcFcnV+CLFdf6cv5
	 LnuyVml+3no1iiM/5jBOeKrg2OASiv3hLDWcG+PzbjfBtpY8xcrlzme4K9KXPPyp+f39y
	 SFokcjlHP5Asm8hgSoWxVOwhEdp9wiOZYuyLh1jW5HWOxGNkCxq3znxBZGpVWKxFbFmqu
	 rUNmsD92OhJVxAyMSMkUppfoDXvRlAiIdVCTS1kjvsKCMI3L87qg7G4saTySX1041c/SX
	 v5tinbARjFuGtubxhrQlQ1vLStgpvPV+G2I8JLkfDgBMsvDpcT3ZCdlPPqaF6AgwMvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mmpHNlVdfAb7TAHvYwOXl1g+nVaVcswOUmgCcHT6onE=;
	b=4lsfIJDvNazMZpxQsVvgCmbUTPBPqjfGr9FUDHSk/gkTffFbE58bUTrFDxBoP8o8X2IR
	 ZYVikwnGgRLa86lEXaEX8kZ4zPuWgmJ2X672ODH8ufINWbX9aZV6zrP32Ompsj2thi5N7
	 ZtJUT/C4HCXTEHnT1HVSyLRKJHv/bGK1ax7MNbCzOSt+Wh3nH/hnN/rmu1tsvlDwIUx5/
	 /86erJPEbeCrL+8/fT87KsvhOLfzXvzjHE8THjpytnCSJ96bQQEM9T3OE5nl5+XKrLl1i
	 dq6cmlBFUQloig5hyNEu1pZrp+E+Fw3tc3YsH2+QZ2ud/C99fc6j6Z4vyO61yCoVVZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LD7YM+Xh;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C1A606A335
	for <linux-remoteproc@vger.kernel.org>; Wed,  9 Dec 2026 22:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69C1A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LD7YM+Xh
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5587af3de8so241245566b.2
        for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 14:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854065; x=1797458865; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mmpHNlVdfAb7TAHvYwOXl1g+nVaVcswOUmgCcHT6onE=;
        b=LD7YM+XhMASA3HiTp64rLtsqbeGBmMczYieXzJkbyxao1q6jqagrypqitjgkQHm5p0
         NpQ8K7qeC4Uoneg48TBc4kpp4z2FvhovoYn4omg0nVSJ9XKDQwqLqeMnAFcCxB0TtvKx
         c2LO/saGGrVX+6dV6wHnDS75jfQJ6fqtjg0C+oUrhhfO10fMvvXD/jrO8BTWYArl+BYc
         foXL8zrWdB+myjcDxxDABRoSEqQ2ErmHqi3lDXgPmZJS5eFDB1jSQfLLg/gq2HX+X16c
         LVjTq3StobzxiXMbmMa4SM4q7zL9u58WcUEQY5TWxyRJtkO4cM9cn57w9cAPaI3rM93e
         IULA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854065; x=1797458865;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mmpHNlVdfAb7TAHvYwOXl1g+nVaVcswOUmgCcHT6onE=;
        b=qe3kI89m6cPGqeBFn1JQ58M42Bv8rdMNP1nF9B4GfWqlOVGZbC1j68mCpTZpsW1A2R
         a7tRAq61WSOnaNZoVMiOJgYQVjxWnkNDrLqx7075VgUSDe/H0ecd0me43dsV8HJEy2I5
         qMtMXZbvPW2P23PFP2xeL8PtdwZnLMq+z4WwGaaqRHIMKNxBDyTfvvm+fvyz3THCE3BR
         al6GwjqF1dTjoEfvmWvm074qxHtf8zQhB82KMkmgmbApWbQXzZ/gHI9uxj1yF6qY8VPK
         1WQyfeL4fAcPbB3Kv+pKkTYPCH/rkhfnlNilS325fUu64VG0n4cJYhVSgC7X3hYJWPxx
         sZiA==
X-Forwarded-Encrypted: i=1; AL+hErHsUtTX4PTz4heXE3pQDQgW7BHUHlzDoCaLfm6XzeQM7ktE/dof6uSwn+4vJP7asTU5smiFhCxGynhp3zOnWP+s@vger.kernel.org
X-Gm-Message-State: AB4q+uH1E86snfMIsfCsxqwx/RoRL1B/Euh1BEx1hdUyzpuT4bj+Dqvr
	GbYw7qwkafOb2KNaaeKK0OvFrgYJ/9VJ4HaT9FzEM7XVuzMzb7pBJpQo
X-Gm-Gg: AZFdTZdqbOUB6xPreP15hHVwwZL7wrgIjp6QBH51RdwHC8Tcyl5nyiReo33LYlBnwAh
	zGFDkSQj9vgq0ATwa/aY7a3wfKYW/XCCRGgfGS+Icbox1FVzGR97xPeLzOQa17evtfRooQN/nqy
	YRf6DmoD23P7N3K2/2up0YCoVE+JJLiUBULJ8w5lWY04JW/z9d/+/aNhDM84lePm6v5/zEDX1/2
	0011HdvcI3m2erFKzOfZ2tQVyFJUUfDcqL4RUFaaXn6IFTs8shVQG9+rcgkc4slBHVtDbjTugpj
	SXRb/CS950YEU++1yH7Wv+hM/8ggiup7AMruXdiJGGvkSIaXAThrZK1UJXV7cGXYKgA3ad7JDPs
	euual3ufcxmSNa2n5PwDabAxxOcHAuhaz0FjWZAAxp9OQRx+3q13s0QNEy3vM1e0wU5jMYedKfE
	gzpRXGT/zWmTyU+K6IRDzdX3sPNCSCXMnl+M8yQXZZ+HgIHlaq9EZTpCCJYUng12QaMsoZWHkBX
	5anG30yDaLy6QXx/Nz/5RjgzshqE+gtuUlyT+lsRrs6R1xGIRufXaBtegThrzTAR31vTaKB0AWb
	6tePKJsEaJOcfFKA1wMJznriDf5Evh0My+S2Y75qnhyO
X-Received: by 2002:a17:907:6091:b0:c55:8a36:5c38 with SMTP id a640c23a62f3a-c559644b54bmr373966266b.11.1796854064734;
        Wed, 09 Dec 2026 14:07:44 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm116321966b.20.2026.12.09.14.07.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:07:44 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Thu, 10 Dec 2026 00:07:36 +0200
Subject: [PATCH v3 1/7] arm64: dts: qcom: sc7180: set GSI loader explicitly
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
Message-Id: <20261210-sm7125-samsung-remoteprocs-v3-1-1362e367ffa3@gmail.com>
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

Set GSI loading method explicitly in SC7180 as per the modern binding
and set the memory region for IPA. Unset the memory region in SKUs where
IPA is not used.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts   | 4 ++++
 arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts | 4 ++++
 arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi       | 4 ++++
 arch/arm64/boot/dts/qcom/sc7180.dtsi               | 3 +++
 4 files changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts b/arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts
index fccd0931a969..304117068a55 100644
--- a/arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts
+++ b/arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts
@@ -431,6 +431,10 @@ &gpu_zap_shader {
 	firmware-name = "qcom/sc7180/acer/aspire1/qcdxkmsuc7180.mbn";
 };
 
+&ipa {
+	/delete-property/ memory-region;
+};
+
 &mdss {
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts b/arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts
index 58b93c49ccf1..d58ba3f02d43 100644
--- a/arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts
+++ b/arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts
@@ -275,6 +275,10 @@ &gpu_zap_shader {
 	firmware-name = "qcom/sc7180/ecs/liva-qc710/qcdxkmsuc7180.mbn";
 };
 
+&ipa {
+	/delete-property/ memory-region;
+};
+
 &mdss {
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi b/arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi
index 560a650b0966..1896b4ef1c57 100644
--- a/arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi
@@ -421,6 +421,10 @@ codec {
 	};
 };
 
+&ipa {
+	/delete-property/ memory-region;
+};
+
 &qfprom {
 	vcc-supply = <&pp1800_l11a>;
 };
diff --git a/arch/arm64/boot/dts/qcom/sc7180.dtsi b/arch/arm64/boot/dts/qcom/sc7180.dtsi
index 29e345a6a13f..edb5575976c6 100644
--- a/arch/arm64/boot/dts/qcom/sc7180.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc7180.dtsi
@@ -1659,6 +1659,9 @@ ipa: ipa@1e40000 {
 			qcom,smem-state-names = "ipa-clock-enabled-valid",
 						"ipa-clock-enabled";
 
+			memory-region = <&ipa_fw_mem>;
+			qcom,gsi-loader = "self";
+
 			sram = <&ipa_modem_tables>;
 
 			status = "disabled";

-- 
2.56.1

