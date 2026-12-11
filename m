Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796970130;
	b=TO7f6fImwoUNyozg3Rh8WEyNiI5u3dKx/586l4vOqlfuGVXSpsrxUfAC5WnmouHSimo6
	 NGg7cYX+GAxdb51YIwhVECLlCtEEcCrCZK9ITuRi/uQx7/qi8Y1hAEk6F+f+xzIhzXNs5
	 Lm1DbQhn8+T5hFXiWH7KzEqrvukc6CJFENcickxM835K6EOd+U6jQKWbAh6fTMyV+p9kW
	 nspESkiaqIpd94ALt/iyjM9lKcfeNxy+93A6Vh/vJBYvBPpw1hPCz7S9+gWrb2OL8siM9
	 DzMARwzAMFyugx/PYlRL172PiVFJWupPHHZxDxKd5sJOl4EsmkiOY9REP7Ei2Su/upg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970130;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=U4gjf1MXbrn/v3NQR/R6uRaVk0DhbL7h5EHds8fm+vE=;
	b=JMywt8dkNv8ZqYnIfMI2Q2ffWyu710KKpkfCMYOgEvQwddnVI9NR0Hz6x6n7NnnywQOf
	 0CU9AfAdhmlSsGDk7Cnd2e19IO6eLiJiM/vzEfye9F5F3Q+CVbnNNGHFWiK0vgLpjJBrf
	 +J6ConzMmk1YiV/13N9xLMQUAXw+YRDh0KOrjVHlEuJ4oWJxcBdmjsot3AccrYJKna3wZ
	 sjOIpSCPjsaWP7Jdgb2lKNkE44W3zzBXCTQM3n1eebPA6erHLORO8Sik8qpkP0ySYrL2r
	 7fkfXVkgY0e/TOMlE2bbEXhLjiQhsZOe6EtL7k4nDQuRd6De/UtW2fqgoE6GbSChueQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SbB0aHKx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDCB7606A689;
	Fri, 11 Dec 2026 06:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SbB0aHKx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796970130;
	b=Bfdt2/xgfGWUeiu4+A+JNRIWXU7cP6ncyT3d1CMXhhvMW4Im7D/T9hBGfRrJOWi6PvDw
	 39CFkbxrGnYenwciSt95F1+xSrnKvxmnvoS8wNqubv2Rnb0VGuCdkJFbDsYFOO8jT7RC7
	 K0u5Z2k7oESTMjGvUyuwL84+CHkAMjZgzMLrXpkho+IxbqZonMRMN8qIGwG4owACl1Ahz
	 WqP+UWXk7OYWq44oYbRKmMX5njQYK7UEUg6cyUtjL8TpMXfAgArcTlvu/Q8VKPaOn8Yal
	 S8ncnRCtK350OesEFjmC9NG/gTFf9PZIIYKJvYIPo3jpQbn3Zls7C3C5sE7pDIylPaQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796970130;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=U4gjf1MXbrn/v3NQR/R6uRaVk0DhbL7h5EHds8fm+vE=;
	b=Gap2uTDye8nFDx2xR7J5BP17Z5RJB4yMKH0a9nPuDFiVFCarYIbbdTuswu4pl/rxTP+V
	 ims++VtmTaScnJhCK1cRX3KsNzVQtS7WBauw2KVy+9c0VUDfjXxE19cO0PQ7QtDKuIjkf
	 xo7nYbBrdXSG0Zeo4NhJzVwFfLkj69ccb19TGegE/DI4E8GdK1mV4sOg4brI1wBmcrMJG
	 e6jnBQupzLfwnH0xcYv/N+16x7NO7ZoEFMmR1f96S+e4hS+J0nASwnUh1nGD+5+woe57b
	 HJKI2ekES+g2xoVJ4J/dD2vB46k5Je6ktNUlZr+ZxC4+J6rUphI7tMGiUfX9ENal2Ig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0E7D01F00A07;
	Fri, 11 Dec 2026 06:22:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796970130;
	bh=U4gjf1MXbrn/v3NQR/R6uRaVk0DhbL7h5EHds8fm+vE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SbB0aHKxRIeho70/O9wmeA8OBOgoGS6QcwPAFQU9dgC/CV60c+HDWoqbnuLKPdcj8
	 3E6m2W9koo/18tOwZWw1bORSSFPGX5xASNn8hWij5HLksipP93oMjkVfRvqNJiWF9Q
	 eeyNiKqzPRXodLJaAzPv2eUnqjC0qoB0YY9kvkJwV/Xcdzp7xmTfR8U+0rfG3ufu6F
	 2yCRZQVemCjKecB5DG9Dw8sou9v6GuzT+7MtSfHNGJnEl+gAl0y5DVpUFFPj7KOofc
	 YM7i95oUIkqaOC7AQuP6Dynn3APHjk2zqA5sL+63XWAR08t+vPhw3SKBnbTgiJYJOH
	 byKhuJ/WFvvWw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8D10A5256E;
	Fri, 11 Dec 2026 06:22:09 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 07:22:07 +0100
Subject: [PATCH 3/3] arm64: dts: qcom: msm8937: Add ADSP remoteproc and APR
 nodes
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
Message-Id: <20261211-msm8937-adsp-v1-3-769130a489df@proton.me>
References: <20261211-msm8937-adsp-v1-0-769130a489df@proton.me>
In-Reply-To: <20261211-msm8937-adsp-v1-0-769130a489df@proton.me>
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Abel Vesa <abelvesa@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, 
 devicetree@vger.kernel.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796970127; l=3943;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=ePQ5iULcLoSzhrEid9w6oU1ONmIgNogfxJAq8IZZQQw=;
 b=O+jdwpYUzYv7+Q1Z8yqt9Bjgka+pe9knMmqBmlLyhcMuGbpvkD+eomePbLBRZcSa+Xz0sSLSA
 lk3h8iXME4NDMXScp4NjoHZQQ4lT6JNFv0FZZsUOI7fks2E4MKQsbeO
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

Add the LPASS/ADSP PAS remoteproc (remoteproc@c200000) with its
SMD edge and APR services (q6core, q6afe/q6afecc, q6asm and
q6adm) modelled on MSM8953. The q6afe dais node intentionally
has no MI2S dai@* children at the SoC level; boards add those
along with their sound-card wiring.

Keep the node status = "disabled" at the SoC level for boards
to enable alongside adsp_mem and board-specific MI2S/sound-card
wiring.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 arch/arm64/boot/dts/qcom/msm8937.dtsi | 110 ++++++++++++++++++++++++++++++++++
 1 file changed, 110 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8937.dtsi b/arch/arm64/boot/dts/qcom/msm8937.dtsi
index 7de6447de..3ad4cef11 100644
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
@@ -1840,6 +1842,114 @@ frame@b128000 {
 				status = "disabled";
 			};
 		};
+
+		lpass: remoteproc@c200000 {
+			compatible = "qcom,msm8937-adsp-pil";
+			reg = <0x0c200000 0x100>;
+
+			interrupts-extended = <&intc GIC_SPI 293 IRQ_TYPE_EDGE_RISING>,
+					      <&adsp_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
+					      <&adsp_smp2p_in 1 IRQ_TYPE_EDGE_RISING>,
+					      <&adsp_smp2p_in 2 IRQ_TYPE_EDGE_RISING>,
+					      <&adsp_smp2p_in 3 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "wdog", "fatal", "ready",
+					  "handover", "stop-ack";
+
+			clocks = <&rpmcc RPM_SMD_XO_CLK_SRC>;
+			clock-names = "xo";
+
+			power-domains = <&rpmpd MSM8937_VDDCX>;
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


