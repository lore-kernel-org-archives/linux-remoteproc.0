Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417183;
	b=hllZa92PjlkgJhl2ZkU24Jm+uQ/CE9AgcMDg55WeD9k7ADXZdq4o3EdCrCTqNezokhdF
	 aArFPqSdXmvBHhclrNple2v9nYn0pL5HDYjJaAWWN7rQMy/As48YzcUqFDYCXm8fOa45w
	 RHZbzq6Vx69vuhXv38T8nFw0MAtsSa2uHC2jP4zmOhiRWx9ZgxybCW/0LEcRzCjFchgu7
	 v6eaVOe1GJdB9o6gMWVHKNB3uV96Hb26B96UUoyUfzaX9cvd56eE1U/nlPLtlUW0qVwzS
	 CIEjWLjLcmYJ8zd1vXekfSWUJ8UnSfdGNJRImaW2/zRdF8VGyJU7d1xrO4pxrpeo6VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417183;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=yq/UOvwgSBo/eV/Fq9j+9NeuDP73Ze8AnGBWllzh3VY=;
	b=qLawq8/s0dibU5eRI5u0kdum2yMlm/a94+xxabxt1krcE2DyVfwcT5dfbYIfNFLKjP3/
	 1DL7P6aVdx4OAEKHfeb3Mma37NTVQ13ehhnfghVo3dru0dfFNCuIS+j1sN/2mf/PxmQrb
	 AWcPoliiF2GAVoB813tRVXo7Gtc80RgJ2lHm64tiQFPgES569NFkuvfhx//PY31mQ8j2k
	 rqCZpJX6YO9ZMhwI7LsC+bnTr2gkh9bzMHq9wG5K4r5iTi2PTPMxuOzwjzJKWsEd7WXgj
	 z1lZmNBkmSQLGk7XVigx3IhaKTCBfBp9KhK7p7k8UzvOunOic3Q6SqzNG1sLQuvm2xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3pDEEXV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F84D606A339;
	Wed, 16 Dec 2026 10:33:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3pDEEXV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D26081F0156D;
	Wed, 16 Dec 2026 10:33:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417182;
	bh=yq/UOvwgSBo/eV/Fq9j+9NeuDP73Ze8AnGBWllzh3VY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=D3pDEEXVWSIRMXddiANOqdBSfel4uCaYhmZqI0sv8RYH4+e9URQ/yfHduIouW+pJf
	 neJRcSYYUTWt2ZwIKzS0pW+995v8U/0QFtxkYk7cpcfEvTLkcG5O9xFGENhknANzAo
	 aNV92BnNwxhjhHxfZGSsou35+2v0EAIq4KEMDiyW/ufXyfYioxCEyOQVk8hhy2AMgc
	 FNoFE/1zPmxl5Z/MgAB0W3t+wWOnO8FLEJ6JfJFt575s/B7PHz0Rl8KGQI1KZ51+95
	 dQ6XSQbztGzB+Bi2m5GYA3MNqEyIKdsLz1sgxAxogl36vZv6UQyk5a8sdJqkZu9aVL
	 lzR8ch7OfHbMw==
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
Subject: Re: [PATCH v2 2/3] dt-bindings: remoteproc: qcom,milos-pas: Add
 Camano CDSP, MPSS and WPSS
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Luca Weiss <luca.weiss@fairphone.com>, linux-arm-msm@vger.kernel.org, 
 linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261214-camano-remoteproc-v2-2-a04dc8dc8d0f@inferno0230.in>
References: <20261214-camano-remoteproc-v2-0-a04dc8dc8d0f@inferno0230.in>
 <20261214-camano-remoteproc-v2-2-a04dc8dc8d0f@inferno0230.in>
Date: Wed, 16 Dec 2026 11:32:59 +0100
Message-Id: <179741717925.18224.14033337323206999235.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-14 18:45 +0000, Aditya Choudhury wrote:
> Document the CDSP, MPSS and WPSS Peripheral Authentication Services on
> the Qualcomm Camano SoC.
> 
> The MPSS and WPSS are fully compatible with the ones on Milos, so use
> those as fallback. The CDSP uses the MXC power domain instead of MX, so it
> gets its own compatible.
> 
> Switch the allOf blocks from enum: to contains: so the constraints also
> apply to the fallback form.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  .../bindings/remoteproc/qcom,milos-pas.yaml        | 57 +++++++++++++++++-----
>  1 file changed, 44 insertions(+), 13 deletions(-)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
