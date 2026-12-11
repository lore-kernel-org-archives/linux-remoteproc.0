Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007692;
	b=YX1hkftp/TG5mCkQ1hGceHOzW55d/E5qMTpMCNUsX9X4+flcySxEy/c2nq++9bvn620l
	 y4uWCwIRHVYRRShHhlNwJgwJlfMRspDIUXE7oeQCoWSc9Wome3fdSzr14qAs+U9kVKcaS
	 +e5t3eLXAckPMuI0nprL6jLvzCT9wNaxeGyIynsbOOaUa0SS432alUxHSuTK8oT6QWJjA
	 SIDP5Jai21kC/9eq/o0PyDMwMWRyoA8FBA9jysP/S8ex5h0BN8VuI3ERvFg1dxURMxIih
	 e9eZ0ssfZ10WwjIRUsPKCilZv/wU8mA+WxyGvXHI444vmzjz4JxV/RkAzJKEV3JJlaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=JkLKsp+17gARIDnDIxGK868R1A82A9Vop5ZODTfMMsg=;
	b=DljweH41w8Z8kKeAMNyQH6AzSNHEPbpJH4MAlVswPa+cmVJi429ZvmthsVM2LFz4qCh+
	 l3FouQ5NdJDz03XWIYIQKkLa4mICX1vFYV8+EKyPGheO22Va1VjapFZ7Jrope2G4uVuBk
	 TzATrtbuLC7r+XZJ3PjM3tgai+UIuI6KB0d3lqOw8tKoWo3UpQg0Bah3EE1EsL73eZiQA
	 FspB5vS/V7hbThK0nI4x53V0zbeJwbB3eGvKMEPga65FcYK+Ts+8gTzxEWgbiHccZvcfN
	 6FNj5LLPRjSeghIZH3U6wa2D+o2Ndf2iSd/wsr+CHySmf69pJ+Q/3PpNl8s8M5CofKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNwwbe5F;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71AB5606A327
	for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 16:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71AB5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNwwbe5F
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso1333750a12.1
        for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 08:48:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007691; x=1797612491; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JkLKsp+17gARIDnDIxGK868R1A82A9Vop5ZODTfMMsg=;
        b=YNwwbe5FXknN7Bs7ycFby8DIPy4T+ioEt8l8C63Phu534CqCHllwgcEGo4XYZKAaiG
         Fm8zWu/VZepEfwIO6wEEpaRtnarcGFggPjhNY440lNXNrvfdJxNQ60PiV6menAJSoIOu
         xUqFj2OmrvlHJGqeaps1DhIaXMgC/iQ1B6JhBYBqoEmvFWU+Eu/VFs1OK/NGAUWBvMo1
         IJC5EPQpmEii2bBWiWSnp7v2EnQ68xLneoRsNncipJ+duX6NybLpF5TVPFVb+qP7onEp
         UjSpG/9k9YSTOTXrKlLyFE+CCFXm/Y83y/DGTDA1vC4qD89iB6D9SPXJGY60ntso3KCX
         ar/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007691; x=1797612491;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JkLKsp+17gARIDnDIxGK868R1A82A9Vop5ZODTfMMsg=;
        b=aXaskIHUEWcGxlIyoptfKMGNJdaKZz+cgS5GFaTLdXdz2RzeNlEYgobdjeQHhdji11
         3F5XTW8p5B5St/2MBMiX8HDNM4uVrASusMYeVrUde5H0yF6bGVn25JUMNpCMVKCYX43A
         m4HDJMt6bBVbwLHP0D+yDSj8MgpV3iaqBMo5Vn2LZSztWcWyIvmZ30aUDNF0WDnon31y
         WmOzF/z8OB/bgCIOtjwNhoSTSviQiT7wDG7pK4fPH6cVSyF2JqrHk+6jdLtMP7nAigaU
         Rn+aChbDHPQAVyAIp8hRo2UOqyfLPDAvBA4G4S9yliUcv2jIO5Qv68sbFDRBa24PgJ0h
         lM/g==
X-Forwarded-Encrypted: i=1; AL+hErHlpeOAUPmZEXmyvHiN1day1vbgjw1KmPIEi8kjv9PiWkhuF97SFkvytbiWXW8XrrryfnENviVH9QGg6HcBnlDV@vger.kernel.org
X-Gm-Message-State: AB4q+uHXscfCFkpQyAR00VN5gX1Oi87ZInQM/ty1TICH5hE5t9IN0XVb
	4LGq98zBMnUcKqQdVFVrW1IVi5zXd2PXsakdLQnJeoyOZZLSX/2WF35bIx13EQSP
X-Gm-Gg: AZFdTZf3RqvxREdP8lsPWdq8sQRUPsivgKnCyH1VkUmE6k7k4fMiRVPENPXGFIaTk1c
	yMP/XGnjPYQOfaWxmQVLs4x6skFQyNX+eU0Q2gWXycJenJcZ4e/dVCBgZsUJ3fw0yH7WUgomOfp
	bOLG+kzvOHMt1epuUj//f+evqbDm8zKBMRL4OzQ6aCKZ8gzwv3EUfaobCrNUrTQNwZemH3FpFRD
	6oe9BgtkOAhCspTwSb7PrIxVT85Aa3jJg86wzKNUyV+Q+av/5SqJqiKu1i0Uo3SUsPdLmNWqAEz
	7x2S5LmlF8S9A4kPvQ8ZTOangBmsULlEt1u5rmIA4zGAoOXYJr7E6mSfM8XY7rBD6dXuNrGWDE2
	UFANn9+d2aee7aqqcAE8SdqI+vnhzkWwDcKg/v53KVLBXdw/r3Bg+xhDb/osNT2jBaFRTGedC/j
	2hEcPrWJ/rsDUSMyeHWU/2HBpWG/XaTkQw5WshD247pbKG/0AGi6PtmVidUzoS622qbkXuIdKK7
	oMfm19C+R5XAY4P+XMnpXrRV40bRwJp1x35nzfApufYKq7Liz35vXLWMebCZGlGH2ZkykNCtg+w
	FuRaJirzKCZUR4RK2hP/Tqge+fJNc9rbjivQLb8TcJc=
X-Received: by 2002:a05:6402:1357:b0:6bc:a904:b3a2 with SMTP id 4fb4d7f45d1cf-6c16c7bcc57mr1565200a12.20.1797007690702;
        Fri, 11 Dec 2026 08:48:10 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:10 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:47:58 +0200
Subject: [PATCH v4 1/7] arm64: dts: qcom: sc7180: set GSI loader explicitly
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-1-6373edc3cf60@gmail.com>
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
 linux-remoteproc@vger.kernel.org, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2

Set GSI loading method explicitly in SC7180 as per the modern binding
and set the memory region for IPA. Unset the memory region in SKUs where
IPA is not used.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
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

