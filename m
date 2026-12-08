Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.31.198.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771633;
	b=Cmt+UtCggUDIVINu7b8c2ohJURMq0OnZUXiIeYItwz2KAtP/HmvQSwpM9fkbnN2tO/8z
	 +q0H3wc8zPCHT9Y7EMiPh+JVcWj4/fAGeozz3ra+PeTgKNWZuz15SpSFuwsT0iUK1pmr3
	 0ONOD1yfoJDmoDtzELN+Ep8wkg7tAt3n9lX1Yxc5ONCIf7Ks0/c7bMn55T075af6YojPK
	 6SRloJsOZtjX0P1CT634ZqwvBxT6Jdnmkn8jTm5Qb6Q47GnFvselGy0n89ZtrsBY8nyYU
	 EJZp4SWQwYn/0xA4s40TZwpXy/gxZgOUZ0xtN5IU5S5LH2Dft9VAI5BzDGJIINRcDZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771633;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ggdgUn4RnsXq75xP8dqRJFXNr3Hor6vd5jmSjXU375c=;
	b=40OI8HuUBIMnuZ6kxKTy7jO56DsibNME8BVFCVF8nqgQX/WuEFhTrriXRR9aozerjxSt
	 M5hKlginUND71Leq7iAoE/yZHZvj84EYFKCQkaamLJeZFhXaf7dUrVLkcOCt9k4OR26MF
	 pCT/kbSTSrOQWjIwvPex+gPBCmk55f87RmxBQR/Nqunkwt8de9DfgvmbpqpQZIHewtOxJ
	 MQtHEG4G0JpS9u6cTsiVSZ0kHUmFZAMEX8XMjEE3fj/YrTftPdv0k01YcY6AhA0KV1DbM
	 aCDR7U08CWbqonRdr+8o7ZyHnVjoGaMkfRGGlnSzEnZvOBS+7rZ95iY8+Jg82FgwRfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=minlexx.ru;
	spf=none smtp.mailfrom=minlexx.ru;
	dkim=pass header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=yFavfwb0;
	arc=none smtp.remote-ip=31.31.198.150
Received: from sm24.hosting.reg.ru (sm24.hosting.reg.ru [31.31.198.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E877606A31D;
	Tue,  8 Dec 2026 23:13:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E877606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=yFavfwb0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=minlexx.ru;
	s=dkim; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:
	Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=ggdgUn4RnsXq75xP8dqRJFXNr3Hor6vd5jmSjXU375c=; b=yFavfwb0JzmSygvNAkUeP+zIcl
	GBpBT6Q1WF8OMBcRt5spJcTSLNYYKvjWMP/4qucWYwhlNlYD1KXsUxRkEV+oieuqb/V4nhFZ1fpWs
	Jh5DfEPO+SyIdJD/agWeRsiqqoi9npy6bPol/b81l5M+Nhe83Q6hP88118vP7uB56Txc=;
Received: 
	by sm24.hosting.reg.ru with esmtpsa (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(envelope-from <alexeymin@minlexx.ru>)
	id 1xb4NV-000000002x2-1afV;
	Wed, 09 Dec 2026 02:13:46 +0300
Message-ID: <ad95ce60-b06d-4e2d-8bf8-e1ce173a20ba@minlexx.ru>
Date: Wed, 9 Dec 2026 02:13:43 +0300
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] remoteproc: qcom: pas: Vote the SDM660 ADSP's power
 domain while it boots
To: fabricioakio@gmail.com, Bjorn Andersson <andersson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Dmitry Baryshkov <lumag@kernel.org>, Martin Botka <martin.botka1@gmail.com>
References: <20261125-sdm660-adsp-proxy-rail-v1-0-b91784c69623@gmail.com>
 <20261125-sdm660-adsp-proxy-rail-v1-1-b91784c69623@gmail.com>
Content-Language: en-US
From: Alexey Minnekhanov <alexeymin@minlexx.ru>
In-Reply-To: <20261125-sdm660-adsp-proxy-rail-v1-1-b91784c69623@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 26.11.2026 05:20, Fabricio Akio via B4 Relay wrote:
> From: Fabricio Akio <fabricioakio@gmail.com>
> 
> The SDM660 ADSP uses adsp_resource_init, which names no proxy power
> domain, so the driver votes no rail for the DSP while it boots. On an
> SDM630 phone the first start after boot succeeds without one; after a
> stop, every later start times out waiting for the DSP.
> 
> Use msm8996_adsp_resource, which differs only in voting the "cx" power
> domain until the DSP signals handover.
> 
> Fixes: a0a77028c85a ("remoteproc: q6v5_pas: Add sdm660 ADSP PIL compatible")
> Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
> ---
>   drivers/remoteproc/qcom_q6v5_pas.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
> index ff2483529d73..d5b03a433a6d 100644
> --- a/drivers/remoteproc/qcom_q6v5_pas.c
> +++ b/drivers/remoteproc/qcom_q6v5_pas.c
> @@ -2050,7 +2050,7 @@ static const struct of_device_id qcom_pas_of_match[] = {
>   	{ .compatible = "qcom,sc8280xp-adsp-pas", .data = &sm8250_adsp_resource },
>   	{ .compatible = "qcom,sc8280xp-nsp0-pas", .data = &sc8280xp_nsp0_resource },
>   	{ .compatible = "qcom,sc8280xp-nsp1-pas", .data = &sc8280xp_nsp1_resource },
> -	{ .compatible = "qcom,sdm660-adsp-pas", .data = &adsp_resource_init },
> +	{ .compatible = "qcom,sdm660-adsp-pas", .data = &msm8996_adsp_resource },
>   	{ .compatible = "qcom,sdm660-cdsp-pas", .data = &cdsp_resource_init },
>   	{ .compatible = "qcom,sdm670-adsp-pas", .data = &sdm670_adsp_resource_init },
>   	{ .compatible = "qcom,sdm845-adsp-pas", .data = &sdm845_adsp_resource_init },
> 

Hi!

You seem to be correct, according to vendor tree msm-4.4 tag
LA.UM.7.2.c25-11600-sdm660.0 both sdm630 [1] and sdm660 [2] dtsi files
specify vdd_cx-supply = <&pm660l_l9_level>; and according to [3]
rpm-regulator-ldob9 uses qcom,resource-name = "rwlc", which checks out
with what you wrote in cover letter.

I've verified it on sdm630-sony-nile-pioneer by executing

   # echo stop > /sys/class/remoteproc/remoteproc1/state
   # echo start > /sys/class/remoteproc/remoteproc1/state

while monitoring dmesg in second terminal.

Before this patch:

   remoteproc remoteproc1: stopped remote processor adsp
   remoteproc remoteproc1: powering up adsp
   remoteproc remoteproc1: Booting fw image 
qcom/sdm630/Sony/nile/adsp.mbn, size 7964
   qcom_q6v5_pas 15700000.remoteproc: start timed out
   remoteproc remoteproc1: can't start rproc adsp: -110
   remoteproc remoteproc1: Boot failed: -110

With this patch:

   remoteproc remoteproc1: stopped remote processor adsp
   remoteproc remoteproc1: powering up adsp
   remoteproc remoteproc1: Booting fw image 
qcom/sdm630/Sony/nile/adsp.mbn, size 7964
   remoteproc remoteproc1: remote processor adsp is now up
   qcom,apr 15700000.remoteproc:glink-edge.apr_audio_svc.-1.-1: Adding 
APR/GPR dev: aprsvc:service:4:3
   qcom,fastrpc 
15700000.remoteproc:glink-edge.fastrpcglink-apps-dsp.-1.-1: assigned 
reserved memory node adsp-region
   ...
   PDR: Indication received from msm/adsp/audio_pd, state: 0x1fffffff, 
trans-id: 1

So now we can actually restart ADSP! Thanks!

Tested-by: Alexey Minnekhanov <alexeymin@minlexx.ru>

[1] 
https://git.codelinaro.org/clo/la/kernel/msm-4.4/-/blob/LA.UM.7.2.c25-11600-sdm660.0/arch/arm/boot/dts/qcom/sdm630.dtsi#L1709
[2] 
https://git.codelinaro.org/clo/la/kernel/msm-4.4/-/blob/LA.UM.7.2.c25-11600-sdm660.0/arch/arm/boot/dts/qcom/sdm660.dtsi#L2007
[3] 
https://git.codelinaro.org/clo/la/kernel/msm-4.4/-/blob/LA.UM.7.2.c25-11600-sdm660.0/arch/arm/boot/dts/qcom/msm-pm660l-rpm-regulator.dtsi#L196

--
Regards,
Alexey Minnekhanov
