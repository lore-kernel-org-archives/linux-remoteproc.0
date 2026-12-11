Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007701;
	b=o/jKL/5cThNhiz5hdiWcPfC+jjhYVK6zxdIY8gkyXVYiUTffQ4WsxzuZkcBob4VFtovm
	 Klw/MJ/wuPA8T2GnD0mOGbeegQKQizJmwx/fD1gsYMJMrHur4K/92qoXlnEqCO+jUHwWM
	 nnTK9a97BMIHFFMowiPftPHuE2WgxIAgQkEsBIzxJKn7lSDYRed7B+PnqLPmJTSN1ysTi
	 TFr8TwdS2Cv/bpD4+m8UiCxZeXzkQxh0Ytnrax3PWu8yTPAAfDPIlfc1VlE2xzscCV8GX
	 YgqX/3rUf6Spv7jy5a1aEaYUY+QiyQyWO+FOKGbgJeomn8Vw/N+Y4sq7yMW3ZyOw+mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Q627pVAKGzEVDF8vlY/ReDGtooDw3IbUMSWggFW7AHY=;
	b=2KKy893thCloaYGo0jQVNtN1/Wm/GtOyaeW9H7CJxLG9KRmgEZj28t2O1ldlUSqjR2c6
	 o5mdLbNMSadYndL/BJO3tZJrKHkULbXeWtqeU5AVVdwAtZ9XDZkivGVoKQ4lXSDYZBBCQ
	 eGflPD+2RPYp5Y9nHB7OZMw30cIyG773E3ggMele8Rxud+2yVMEOlNL6kQ03+unymBDeT
	 heAMdI2MWRVI2QIJG8tHnUySWNer6E8FfdmuvzV6GnAKPPWKz/j7IrLjyo8OFR2Sf91sA
	 +aoqSx36M78futpadlCyyiG01RKIdeb1cwuir737DBEa5FpqMzHNI4in4oxeXZSq+Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEtMhQ8s;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB7E606A32D
	for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 16:48:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB7E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEtMhQ8s
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so1855511a12.1
        for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 08:48:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007699; x=1797612499; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q627pVAKGzEVDF8vlY/ReDGtooDw3IbUMSWggFW7AHY=;
        b=nEtMhQ8ssXfRC2LJQ3FtJfzSIejjW2CpVhZ+1gwOTLQyyfyE5JztRS6WgA50PIg4vL
         AODJ9HiyPnM4+WXB/85oC2utJ8Qt8fUWHgcoaTQJsokz0bjcxpy7Sr4FF4Wa9xm1bVGy
         kctKoq7zMQC2PhSknNKrqAf+3Z4kx4+oIJDwNTBJM9UcFQMYkxFJ0IAL2C2FVAib5mVu
         oSLWi3C624eGl2P6blVjTzZQPgTvd3ApCSza/Tq6csCO3jhubsc8lTIA5LGRBUwTfHbq
         Wzfx30TiGcRkAenRuTREkpGNiWidVKNa5BO+jw32au8o5zhTKLHlyzTQ7JjyC0r0aa1+
         kclw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007699; x=1797612499;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q627pVAKGzEVDF8vlY/ReDGtooDw3IbUMSWggFW7AHY=;
        b=KVo0QikFNvPbXcsc+OOH5TuPucTE2MqlK+vdRc3FVkbXokxLLV16SC3ua4yPSeog1J
         JSvoHV0Uzv9GrItFDD6AWU9ebg1Ueag8RSBCT7elecQm0TcKPXIfsDS/YqCC4fQc9qU7
         XPogBvf1YvXP77gcquUMHH7pPmQ5fDOArKPBLPdE6NBFVsO5IGg5Ln6l35EfKI2nkTIt
         q7+oCzqGbcCKwY9OSuiQ8y9OKNEDxKlYezq096sBjs68yLm+10o8GziCYWNz49JZLF6K
         1Eum+zUfRAbeggZvHYwTp/oy8sXe9f9qHoVyVQIZ8ZPallGfHSqhm1Yx7yQXe60WL+Gw
         oxXA==
X-Forwarded-Encrypted: i=1; AL+hErHoBp/tsle6k3IDUHJ0K1b5VEfVoxHAek9xMh4O9vyYxsOeOlaHT0I5mYL6tHW8L/SeoECBciLMZVLANIDPL3u9@vger.kernel.org
X-Gm-Message-State: AB4q+uHM0yJOKBJUomihOQGzp3ecnd23MHlgjMjuKcR1NbZfKgRJ3cNV
	fIWpl1DddKptAqg9pNPX3uIVbakbnPq01TosZWd9a8xmKpJT5YJ+u44G
X-Gm-Gg: AZFdTZdYyAAV+oyJb86jq36X71NOE2gjy8//BtfbRUmfATs6zBuRB26JQusRQCGzR7/
	Rb7XUW1DhjXSTzV3O+XPlahXOuOC+/tcdilJCmdvq91czxJNy9gJiTTZajlrWB0Aty1ye7fhfoH
	8vw5Cpst6KS3vRnwXNWj946SbL8gn79G2nf0BMUMeoujVEKsSIh6mUvNNNpwxOrXyDiq+1qSHAS
	EDYX1YcbCkl8nkJL2H4+/wE+tsQbVelsfE3UfWfyFS0bH8lKkNjL9rDG0UczkL1J43J2VsZXeCB
	Rz65vNx3CCy8aqweEf2x1BKxFLUtqFNc+U9IRCm33ASJ2d8WJJkWliuGrmtC+9UcUQplJuF3JOz
	AY/QtXakDqC9A0Z5fbu5SiylHPhJsx/mEziJCuvjl8pByuR0O7gJOoMF+kqJtTErosvcHsC5yLF
	ZJDUjxCAOgQUWWqb2RE55dvSle8lFLKeZwVDfRDqJO1HjItB3KBpKjbwNEa8R2nbd7onNpWfQgV
	e4n0AUhUEevZ7mXUcLnLwlfcSrvWwhwl5s0E4bOY4DglIzZB3CRFHOioq2u8r6qvpSnh3+14EYn
	pR808F9I23+Pwn1NV0dHDwI3vTfiDrJ9tvrbf4HIIHE=
X-Received: by 2002:a05:6402:a245:20b0:6ba:12e2:46f2 with SMTP id 4fb4d7f45d1cf-6c16b361229mr1761713a12.8.1797007699243;
        Fri, 11 Dec 2026 08:48:19 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:18 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:48:03 +0200
Subject: [PATCH v4 6/7] arm64: dts: qcom: sc7180: Add CDSP remoteproc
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-6-6373edc3cf60@gmail.com>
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
 linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroks@mainlining.org>
X-Mailer: b4 0.15.2

From: Vitalii Skorkin <nikroks@mainlining.org>

Add SC7180 CDSP peripheral authentication service. It is fully
compatible with the one found in SM6350.

Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc7180.dtsi | 93 ++++++++++++++++++++++++++++++++++++
 1 file changed, 93 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc7180.dtsi b/arch/arm64/boot/dts/qcom/sc7180.dtsi
index 81aa0edf9dd2..59e32575708c 100644
--- a/arch/arm64/boot/dts/qcom/sc7180.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc7180.dtsi
@@ -2829,6 +2829,99 @@ apss_merge_funnel_in: endpoint {
 			};
 		};
 
+		remoteproc_cdsp: remoteproc@8300000 {
+			compatible = "qcom,sc7180-cdsp-pas", "qcom,sm6350-cdsp-pas";
+			reg = <0x0 0x08300000 0x0 0x10000>;
+
+			interrupts-extended = <&intc GIC_SPI 578 IRQ_TYPE_EDGE_RISING>,
+					      <&cdsp_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
+					      <&cdsp_smp2p_in 1 IRQ_TYPE_EDGE_RISING>,
+					      <&cdsp_smp2p_in 2 IRQ_TYPE_EDGE_RISING>,
+					      <&cdsp_smp2p_in 3 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "wdog", "fatal", "ready",
+					  "handover", "stop-ack";
+
+			clocks = <&rpmhcc RPMH_CXO_CLK>;
+			clock-names = "xo";
+
+			power-domains = <&rpmhpd SC7180_CX>,
+					<&rpmhpd SC7180_MX>;
+			power-domain-names = "cx", "mx";
+
+			qcom,qmp = <&aoss_qmp>;
+
+			qcom,smem-states = <&cdsp_smp2p_out 0>;
+			qcom,smem-state-names = "stop";
+
+			status = "disabled";
+
+			glink-edge {
+				interrupts = <GIC_SPI 574 IRQ_TYPE_EDGE_RISING>;
+				label = "cdsp";
+				qcom,remote-pid = <5>;
+				mboxes = <&apss_shared 4>;
+
+				fastrpc {
+					compatible = "qcom,fastrpc";
+					qcom,glink-channels = "fastrpcglink-apps-dsp";
+					label = "cdsp";
+					qcom,non-secure-domain;
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					compute-cb@1 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <1>;
+						iommus = <&apps_smmu 0x1421 0x20>;
+					};
+
+					compute-cb@2 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <2>;
+						iommus = <&apps_smmu 0x1422 0x20>;
+					};
+
+					compute-cb@3 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <3>;
+						iommus = <&apps_smmu 0x1423 0x20>;
+					};
+
+					compute-cb@4 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <4>;
+						iommus = <&apps_smmu 0x1424 0x20>;
+					};
+
+					compute-cb@5 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <5>;
+						iommus = <&apps_smmu 0x1425 0x20>;
+					};
+
+					compute-cb@6 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <6>;
+						iommus = <&apps_smmu 0x1426 0x20>;
+					};
+
+					compute-cb@7 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <7>;
+						iommus = <&apps_smmu 0x1427 0x20>;
+					};
+
+					compute-cb@8 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <8>;
+						iommus = <&apps_smmu 0x1428 0x20>;
+					};
+
+					/* note: secure cb9 in downstream */
+				};
+			};
+		};
+
 		sdhc_2: mmc@8804000 {
 			compatible = "qcom,sc7180-sdhci", "qcom,sdhci-msm-v5";
 			reg = <0 0x08804000 0 0x1000>;

-- 
2.56.1

