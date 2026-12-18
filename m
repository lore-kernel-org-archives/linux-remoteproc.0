Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797581793;
	b=TZthe+JP/1gJ2PG0U4DEmi9zdrQhqlF25TYb2jOonLDK0S5zhajgVlmGZvdGwSUUEdg3
	 tsibK9fKS8Cq1/oosk28c4X0NUjttblHy2tf7rrASeyrfiOBoXXyWNq1VKWVRP77w0n++
	 7/OWeTHUaRp0YauNZz9I1cDkxOAONJr+n2CGZfmoD710n9HgJNnLOvhl41dsWwBefJxoy
	 2RWhZjCqf5aWYCuSHddRMBvfm4J7taLjGLx6xICy07hsv8nzlqJ1hK4pFc7Hru1xDkFSQ
	 noTTuZe93t5sJ455GtWSx7eOcxzoySQqYA1NaHWqm37SGt0gfDdI1pvp6DSwsrIRL1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581793;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TJReaH4u+cl6iHAic5pojkXJdq8zxkPRTIORX+FLukI=;
	b=ZXrFF2TRbDDa7oQQkgZBJ5hvmHHNmB5vI1wIIlICDgqFbwpTOQY7cfPsUevHozvivjkp
	 cXxrsT9nd1NeT0OWzLDNwOpvSQtVo15c3qMMaDSPskRjWFPTpSnMb/xlod1CU1fIppKSR
	 mjs3Lh6bHsAJ0kre7L6nzUqJcpFCUvuMk0MGvfWB0n8A6DysXgAry+HgyOdJPvdTCWeCZ
	 eqGI/7zo4gWjSogZ6bhGS+c6t5GKzJeWlRLdo8DBQzPwNGmgYICxTw3o5uvIiT+hl7Z7V
	 jwiKZ127MR8Rpp4FeoNSLKvIrBw9vcIn1ejALPXxUKfV3YSTAH1Qwwn9ANK1weLAFwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWYzXi1Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B86606A33D;
	Fri, 18 Dec 2026 08:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWYzXi1Y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797581793;
	b=i+Zg59DfkFvu4FxqZHwwX7c4Lrfqf7cRyuTPlfE4RyT7u0HRh1Qjdg1Bj/BmFnV6W+CB
	 qtCURh5gX/0OSVTXhiyBWH1uWQOhcA0Tg3DZMBLTYvrW1865q1NiL4KdjcypsL+qOU4xC
	 BmcUA8KUIUc4ZH2wOLwBs5HQh6qV/12iX1cpgyEHLzYc4DtlQtUEWuguzgNatdhryeH+4
	 6tfjKYCI84DEnflSW3oZXAoBnechqgLrxXrLISED4knDgr5YKKuvM1mCPMpsnmVbtbKVq
	 8rbMEN8OCQqMtEpTry+Qq87xTpKhwa0HyEX9rFPh7RZtZCAd3E1zokcc3W9cFU2+txw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797581793;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TJReaH4u+cl6iHAic5pojkXJdq8zxkPRTIORX+FLukI=;
	b=JFZmR/924c8+MmLJky+9s6nc9WOwbbJZm/VbosKm8ORWxbgTAopVq0YjvXzkVpve91ha
	 SMcCHn+yArmWJKDkf5FCL2pdKOHDU49/bjdHIs8/K8TRclilX4pJlS2lsXvTtA8K7LguW
	 521pBiCro4SZ1RCvb5FVm4IR/hRWQXEyOm/gkObJUmwi5iAW6pDxjK0KxjkRJjSe5H8G4
	 Rsm7OpWfmjWRIIn9UxDe+1S30VVTSBNyDcQrAe2s5S6gk3uNyAiMfnRDujO0P1c9FWxDY
	 mXT9hMOqxuwR5e222wZRRPX+g/iMcorqBPqxSkmVmuCCwu9/vILQTc2wzLjMsVvsTAw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 80DC81F000DC;
	Fri, 18 Dec 2026 08:16:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797581793;
	bh=TJReaH4u+cl6iHAic5pojkXJdq8zxkPRTIORX+FLukI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZWYzXi1Y+PI+DlQ6QHwsFN6zdSllEAf+BCjc7JSTgpup2ZyVFykTvz409E8ZX0ZST
	 hxHtNJ3lDpGcl+8BG+2NsDEZZgNouwfB7WawTyq3gnm3WF/cOdbfRY0fDPzYTADW4g
	 oyBOmBTRx37nb2+5ngMVfIEpHlQj8DfH4/cda31gKHj+unTXnI5jZZHC5FZxrUCVuu
	 SGZXPho2qBEf2nlvaKyIXqWJc7hefiZ3H7BNTseaI5m/wWNYukdQjIWgYws563tTTq
	 luhoQKsrGly6ge1sHW+anK+r73LXCVo4KOpWPamEiabUvX5StFut8tKfMwEChZCHMM
	 iIUTBlyG/zLDg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0A01E496B1;
	Fri, 18 Dec 2026 08:16:32 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Fri, 18 Dec 2026 09:16:28 +0100
Subject: [PATCH v3 2/2] arm64: dts: qcom: msm8937: Add ADSP remoteproc and
 APR nodes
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
Message-Id: <20261218-msm8937-adsp-v3-2-624d4f97261d@proton.me>
References: <20261218-msm8937-adsp-v3-0-624d4f97261d@proton.me>
In-Reply-To: <20261218-msm8937-adsp-v3-0-624d4f97261d@proton.me>
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Abel Vesa <abelvesa@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, 
 devicetree@vger.kernel.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797581787; l=3655;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=aVgTHvBErQ9jt/Kmw0pN1WPkSYws4cVCZM/FoUp9yVc=;
 b=N9yokiMUVFPQI5XFOrX4aIAhGCOh6beKVI4PEa7oYKMRl0+o7cA29gyKvJU9Vkb/DUYCjp9Rx
 LvH1HjY8OHbAtieMm0lTLK/ms3k6/jh5C83vthBKiEk837eFshBKjGN
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

Add the ADSP/LPASS remoteproc node with its SMD edge and APR
services to msm8937.dtsi.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 arch/arm64/boot/dts/qcom/msm8937.dtsi | 113 ++++++++++++++++++++++++++++++++++
 1 file changed, 113 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8937.dtsi b/arch/arm64/boot/dts/qcom/msm8937.dtsi
index 7de6447de..7562f06a9 100644
--- a/arch/arm64/boot/dts/qcom/msm8937.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8937.dtsi
@@ -8,6 +8,8 @@
 #include <dt-bindings/clock/qcom,rpmcc.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/power/qcom-rpmpd.h>
+#include <dt-bindings/soc/qcom,apr.h>
+#include <dt-bindings/sound/qcom,q6asm.h>
 #include <dt-bindings/thermal/thermal.h>
 
 / {
@@ -1840,6 +1842,117 @@ frame@b128000 {
 				status = "disabled";
 			};
 		};
+
+		lpass: remoteproc@c200000 {
+			compatible = "qcom,msm8937-adsp-pil", "qcom,msm8953-adsp-pil";
+			reg = <0x0c200000 0x4040>;
+
+			interrupts-extended = <&intc GIC_SPI 293 IRQ_TYPE_EDGE_RISING>,
+					      <&adsp_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
+					      <&adsp_smp2p_in 1 IRQ_TYPE_EDGE_RISING>,
+					      <&adsp_smp2p_in 2 IRQ_TYPE_EDGE_RISING>,
+					      <&adsp_smp2p_in 3 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "wdog",
+					  "fatal",
+					  "ready",
+					  "handover",
+					  "stop-ack";
+
+			clocks = <&rpmcc RPM_SMD_XO_CLK_SRC>;
+			clock-names = "xo";
+
+			power-domains = <&rpmpd RPMPD_VDDCX>;
+			power-domain-names = "cx";
+
+			memory-region = <&adsp_mem>;
+
+			qcom,smem-states = <&adsp_smp2p_out 0>;
+			qcom,smem-state-names = "stop";
+
+			status = "disabled";
+
+			smd-edge {
+				interrupts = <GIC_SPI 289 IRQ_TYPE_EDGE_RISING>;
+
+				label = "lpass";
+				mboxes = <&apcs1 8>;
+				qcom,smd-edge = <1>;
+				qcom,remote-pid = <2>;
+
+				apr {
+					compatible = "qcom,apr-v2";
+					qcom,smd-channels = "apr_audio_svc";
+					qcom,domain = <APR_DOMAIN_ADSP>;
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					q6core: service@3 {
+						compatible = "qcom,q6core";
+						reg = <APR_SVC_ADSP_CORE>;
+					};
+
+					q6afe: service@4 {
+						compatible = "qcom,q6afe";
+						reg = <APR_SVC_AFE>;
+
+						q6afedai: dais {
+							compatible = "qcom,q6afe-dais";
+							#address-cells = <1>;
+							#size-cells = <0>;
+							#sound-dai-cells = <1>;
+						};
+
+						q6afecc: clock-controller {
+							compatible = "qcom,q6afe-clocks";
+							#clock-cells = <2>;
+						};
+					};
+
+					q6asm: service@7 {
+						compatible = "qcom,q6asm";
+						reg = <APR_SVC_ASM>;
+
+						q6asmdai: dais {
+							compatible = "qcom,q6asm-dais";
+							#address-cells = <1>;
+							#size-cells = <0>;
+							#sound-dai-cells = <1>;
+
+							dai@0 {
+								reg = <MSM_FRONTEND_DAI_MULTIMEDIA1>;
+								direction = <Q6ASM_DAI_RX>;
+							};
+
+							dai@1 {
+								reg = <MSM_FRONTEND_DAI_MULTIMEDIA2>;
+								direction = <Q6ASM_DAI_TX>;
+							};
+
+							dai@2 {
+								reg = <MSM_FRONTEND_DAI_MULTIMEDIA3>;
+								direction = <Q6ASM_DAI_RX>;
+							};
+
+							dai@3 {
+								reg = <MSM_FRONTEND_DAI_MULTIMEDIA4>;
+								direction = <Q6ASM_DAI_RX>;
+								is-compress-dai;
+							};
+						};
+					};
+
+					q6adm: service@8 {
+						compatible = "qcom,q6adm";
+						reg = <APR_SVC_ADM>;
+
+						q6routing: routing {
+							compatible = "qcom,q6adm-routing";
+							#sound-dai-cells = <0>;
+						};
+					};
+				};
+			};
+		};
 	};
 
 	thermal_zones: thermal-zones {

-- 
2.56.1


