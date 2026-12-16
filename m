Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410897;
	b=Ig9PZjmgI+0Z5bvr5iZMf2m2mqmTlwblUJYSvE9UqgKo9JkdSZr0s2ZMwUx1u/64N8aB
	 HZceiHKjA9WJsg4LFsZ4g4Ci6k7baysMQKUIoxMjGCa6qeRcqh5doaYsQmxXesLTALByp
	 VuC/yp3bL9htOl8O/a2iVZS6xFi1Luh3OXHcnzCzxvK02yI97NSONOMUnO9W6Pnmuc+4b
	 E5m89ODlkVXe6wuWNC1LSpaJtJ9K/wXjTGfo+4QGXE7sZg60B8rKAcrQdvLVK+DM0Opsj
	 opRm3PQXCY+ZTL62RAevGMRm54XOPAtgw8V118om0fUbLT0YF9MKUm7BGTQB+Sm06gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410897;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=p8O4vxmpnQITiWlVQ819XHv2DdO75xQ2U4DXjFVaQgM=;
	b=BSF4hB/EXLYNAhfcgWVKWALLS7Hu56K1tkg33EZAwQGAcmUOry0b6aKOXS30OF4h49mz
	 QcV0mM0iXi9YvsPPpfgMZ11qS3NOZmhRfE90PmhN1uFj0E3xlJeplS+GD/XCL3+ulDbtG
	 Y8wX9S3PQvj8Aq8VWudqx6t6UlvBYdYDID5dpyXmQC80vpeoYFhgm5svQv7zxS1OnE7Ul
	 NUMtj7t0ZpHOd4qmsNnZ6DgklnFVn6DGJRiIFhqK5PfdhCrF99LOUW9FHIwXpAIP8dsx3
	 TvejdpQwzkw56G9YOXJvSWmYE/lPVmiBEF3apnLRSwgJ4TN96jB8Tze908jGPSt6bLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHMGjUIW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 389EB606A321;
	Wed, 16 Dec 2026 08:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHMGjUIW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 137AF1F01562;
	Wed, 16 Dec 2026 08:48:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410896;
	bh=p8O4vxmpnQITiWlVQ819XHv2DdO75xQ2U4DXjFVaQgM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=PHMGjUIWPovc6kc8Gz4EfC8yfF7hSllJdtVHNDMToYIuE0htU4buJiu39tfs3hCRv
	 ZAm+XKEIK+63SQ9OO2J1jSpXvRVQL4dKUR6avz7ukS71Q9DhQmRrC5b/iclsGQz9Np
	 8u60VpSy++4T9xjw0szJnmoJvUEICxKP6q9DImibxV63PSvpO8yp7CqKwbgOfKsHmJ
	 mikki6vgo1QVC/PwhvZs3R+K02GbV9OiOq2G+T+fvUXMfFP16VTUlk57+nKda1EtGH
	 gv3qQaA9nhWMpRMaKvjjzyk1HiQ0okWvg4B/E8SXknMExQn554c8zLLgJGd/wN2hrG
	 BnjTJkpkrsvdw==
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
Subject: Re: [PATCH] dt-bindings: remoteproc: qcom,nord-pas: document the
 Seca DSPs
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Shawn Guo <shengchao.guo@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, 
 linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261214-seca-dsp-v1-1-e94f74fb6a3c@oss.qualcomm.com>
References: <20261214-seca-dsp-v1-1-e94f74fb6a3c@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 09:48:13 +0100
Message-Id: <179741089317.18224.8199404523468949900.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-14 16:42 +0100, Bartosz Golaszewski wrote:
> Seca keeps the Nord ADSP and the first two NSPs with the same registers,

"Seca SoC"

> interrupts, power domains and memory regions.
> 
> Document them with the Nord compatibles as fallback.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
