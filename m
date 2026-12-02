Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219664;
	b=QgEANCu8NLGDmr90JMbfJtPXAlwZhdE8ccXj8TzYJTvJnVT/xDp8ea/gATwHFa72ETRD
	 Vd5Xq6o3yW7w1exlq21FycCsAmKwcXcs5rZcTu9jGWIIO5T9E72hDiZ9TwDZNxM0rzpvR
	 p/bj5lUm8PGsRBEa4zu0OlcWsJ422kiq4ujIjdsModymuA9DLlqY4F/3rPBt1gppTsZKx
	 3hp+3FPXCC9kJZWhZD2urL9SEZo+KZrx1idlGP9Uw5fkVTC8LVE8bL1BW9OQDMf3t/HBp
	 +TzUF2Wi9U5CJ9VrqWINy8a5stAVvPYPG98Lr0aTED+EssyupUPsxvUNdryOkgkgXSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=BGJjPBHHfYYXs8cucWhQ48Wq0a1dqXaOjQIs9OyAO4E=;
	b=H7AyWHsPWs+Y6Z1dJZ++Zy/vAGSoYS8EZWzWV2ypl34WLiIW4Eg4/A/SZl9QrvpnCaIp
	 E6L6zutUlGi0AB7e9u7TDAM733wzvedLRIJxMFzujoPMgbceAmotUbrSNlNTX+vAAy/dg
	 H3PVw0gGB/t4adcWPaG8qQSbz4NnSKvpLCN2VszgzUAsGglgwwB23gRiwpGlmQ0rWMJUu
	 WoHN3AogxPtcHVaE8l0wC51vTQLPF3X9mac584cX+Bil/jsS7bjjQRnSoaTz+yPJ9x0/k
	 CL4CYQwFva/i8PiFRdislHJkUygRFSvGVaS9Z7mKcnzYml2kWs0HFaeUqBz28NyVgFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b="QOh/CYFB";
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EDB7606A323
	for <linux-remoteproc@vger.kernel.org>; Wed,  2 Dec 2026 13:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EDB7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=QOh/CYFB
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c51373ae637so1074337366b.3
        for <linux-remoteproc@vger.kernel.org>; Wed, 02 Dec 2026 05:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796219662; x=1796824462; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BGJjPBHHfYYXs8cucWhQ48Wq0a1dqXaOjQIs9OyAO4E=;
        b=QOh/CYFBuRasUflpVnmCi2qLJOF22DMHaiBshy4tLlTVaPN+BujfTDQgA92mQ+SyqY
         Lkxmf5Vh0RsFvqscjMRseg1XPqg6fjwjWq/Hubwdtd8kyiEcgQwXCvOKN+uynOK3xm5K
         hroSR58IJKf1TZxH38kcLZ9RJQYG5KdkknqNAtvzifPS9dycKVtsH5HxLO7WZFKDceKO
         8oJxpS8V+o1cjpb7nex0sP1yhLtJhca+z7DpEtj6L9AylYyEKTvPeBg8YNgBAourotpH
         KQFMfHrUsn3nIypa879Slbv85E6uZn6zuYw1bpuCSQPQiN9c9iYFWJpo0ZNBcpRY+yAf
         1Ruw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219662; x=1796824462;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BGJjPBHHfYYXs8cucWhQ48Wq0a1dqXaOjQIs9OyAO4E=;
        b=yGIgUUfAMWh0YydmtE0f/cvh9rrnfL53kSZnQ590xEqktV7taD/gWHx6kPHFHmoeVX
         MDB6VHGMSGwOWlpYxTPnVrZjRY4Vi7aDMSX8mILhaqtmeVrObmev+5KxPTHhOy4EPPie
         9EOQfU58APGgOIT8ytCD6A8NsYflkrWSiK08uG4fKHm4i4RqpxuSiBEmKPa7GP3qA0Xp
         JUH1FVofOSZgbbaqY9OqeR/MLiVixGTD84LzqgPbbbFzxWIsHExKh3fz4Q4a3A23a58y
         lw+jx/gA3NfaxUaZ0CgRdW706MllW+37fgxKfYxbWkB2W5h+z3NkYuCY6aWo7nj/DqvG
         aRmw==
X-Forwarded-Encrypted: i=1; AL+hErGZWYxD3ZBlacGawE2lbbjzluXJfSxodF3hXieRG16NhsWf+vO3cEDkoVgxzz6jQ7Rp+fbxM72934tqgTGjvUcj@vger.kernel.org
X-Gm-Message-State: APuU4Z/kbXqBbign4Bnd+UHKYcgY8TTbACwhlAZ8a3uy8TrHyC6K/w75
	cIj8WxkyZVcMGGGbtExQ3Eq5X7qmYk8pWeqMDVj8Ea0bEtlaHmmAfDrirm1On/cnHck=
X-Gm-Gg: AZFdTZeUjvc3CTxC8I9yenzHK/THSsW8GpWVnOUC0hTdUnTa7djR0Tz+56gOvTKnPjJ
	Ojp6s4SU55Cw71gKmj9Ew04pMe5tcUKLyXbXUjag0Jmt0mBVae2rhSUlNNVSM6UD6ACv/BI3+YK
	hWfN9h6Vaz4Z3rRnn/2xzTdMSjPZBtKlZSINTMSPOzMk5k9exE2MagvMxMABZv8L5bPuzKPdY5I
	RKOzIw6peTxZVK+z0BMUqv2S7wB1rf4BBU0heKRrm5e3XgWfriQRAu92ZoN19YxYJLRhaSRsrep
	94vRUTy8ypsZd8LgZNuQYUei2Ho1m0xDJDHqFeLy4iJk9DS/aVcJtYxldbOhymCOOtJBGWreAMQ
	JEBs+dNen2yOOh+pbYG2osiBa/wKyEaXP9DxfC/t26IxNrsizl5kZbI0Vxje6i7geUrqn1OsE0n
	yIc7y8YWKpdZlERItGPq9f3AqhofLSTUpZbNQNPSI/Yjj9GB8jI7fVGJQdXlPHfATwHZ+Ot624F
	S7v7XwgAXFBcq59TbZmymTyAhDbHCe36cZCzGi6qZBIhf5Bv2JQzR+N3va0HxKO4xWtaZ53il+X
	wMrGStBQc2sx5vOnD2IeUbrzeiPjVWGKmA==
X-Received: by 2002:a17:906:b18b:b0:c42:4750:8d33 with SMTP id a640c23a62f3a-c513a9abf0dmr2547243466b.28.1796219661873;
        Wed, 02 Dec 2026 05:54:21 -0800 (PST)
Received: from localhost ([185.104.138.186])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202b190esm160686987b3.18.2026.12.02.05.54.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 05:54:21 -0800 (PST)
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 14:53:55 +0100
Message-Id: <DNAAPX3EDXIR.Q7P93NE9DLP0@fairphone.com>
Cc: <linux-arm-msm@vger.kernel.org>, <linux-remoteproc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>, "Luca Weiss"
 <luca.weiss@fairphone.com>
Subject: Re: [PATCH 2/2] ARM: dts: qcom: msm8974: Use pronto-v1 for the
 WCNSS remoteproc
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: <arapaille@atlr-engineering.com>, "Bjorn Andersson"
 <andersson@kernel.org>, "Mathieu Poirier" <mathieu.poirier@linaro.org>,
 "Val Packett" <val@packett.cool>, "Konrad Dybcio"
 <konrad.dybcio@oss.qualcomm.com>, "Konrad Dybcio" <konradybcio@kernel.org>,
 "Abel Vesa" <abelvesa@kernel.org>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley"
 <conor+dt@kernel.org>, "Luca Weiss" <luca@lucaweiss.eu>, "Alexandre
 Messier" <alex@me.ssier.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261202-pronto-v1-send-v1-0-dff86afc652f@atlr-engineering.com>
 <20261202-pronto-v1-send-v1-2-dff86afc652f@atlr-engineering.com>
In-Reply-To: <20261202-pronto-v1-send-v1-2-dff86afc652f@atlr-engineering.com>

Hi Alexandre,

On Wed Dec 2, 2026 at 2:49 PM CET, Alexandre Rapaille via B4 Relay wrote:
> From: Alexandre Rapaille <arapaille@atlr-engineering.com>
>
> The pronto-v2 data asks VDD_MX for a fixed 1.2875 V, the msm8916 value.
> msm8974 boards cap pm8841_s1 at 1.05 V, so the vote fails with
> "s1: unsupportable voltage range: 1287500-1050000uV".
>
> The downstream msm8974 kernel asks 0.95-1.15 V, which is the pronto-v1
> data. The two entries differ in nothing else. Changing the pronto-v2 data
> instead would break older msm8916 DTs, which give it a real MX regulator.

Thanks for looking into this and sending the patch!

> Fixes: c7c0edecfba8 ("ARM: dts: msm8974: Introduce the wcnss remoteproc n=
ode")
> Reported-by: Luca Weiss <luca@lucaweiss.eu>

Actually originally suggested by Alexandre Messier in
https://github.com/msm8974-mainline/linux/pull/12#discussion_r1527896241
:)

Regards
Luca

> Closes: https://github.com/msm8974-mainline/linux/issues/15
> Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
> ---
>  arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts=
/qcom/qcom-msm8974.dtsi
> index f300de74c47d..240e92a8618b 100644
> --- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> +++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> @@ -766,7 +766,7 @@ rng@f9bff000 {
>  		};
> =20
>  		pronto: remoteproc@fb204000 {
> -			compatible =3D "qcom,pronto-v2-pil", "qcom,pronto";
> +			compatible =3D "qcom,pronto-v1-pil", "qcom,pronto";
>  			reg =3D <0xfb204000 0x2000>, <0xfb202000 0x1000>, <0xfb21b000 0x3000>=
;
>  			reg-names =3D "ccu", "dxe", "pmu";
> =20


